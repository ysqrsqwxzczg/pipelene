#!/bin/bash

# Ayakashi Bot Lightweight Installer
# Only Go-based bot execution

echo "------------------------------------------------"
echo "   Ayakashi Bot - Lightweight Installer"
echo "------------------------------------------------"

# 1. Update & Install Basic Tools
echo "[*] Updating system and installing basic tools..."
sudo apt-get update
sudo apt-get install -y wget curl git build-essential

# 2. Install Go (Golang)
echo "[*] Cleaning up old Go installations..."
sudo apt-get remove -y golang-go golang-go-doc golang-src 2>/dev/null
sudo apt-get autoremove -y 2>/dev/null
sudo rm -rf /usr/local/go

echo "[*] Installing Go 1.24.13..."
GO_VERSION="1.24.13"
curl -LO "https://golang.org/dl/go${GO_VERSION}.linux-amd64.tar.gz"
sudo tar -C /usr/local -xzf "go${GO_VERSION}.linux-amd64.tar.gz"
export PATH="/usr/local/go/bin:$PATH"

# Permanently add to bashrc if not already there
if ! grep -q "/usr/local/go/bin" ~/.bashrc; then
    echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.bashrc
fi
rm "go${GO_VERSION}.linux-amd64.tar.gz"

# 3. Build Ayakashi Bot
echo "[*] Building Ayakashi Bot..."
/usr/local/go/bin/go build -o ayakashi-bot main.go

echo "------------------------------------------------"
echo "[+] Installation Success!"
echo "[+] Go Version: $(/usr/local/go/bin/go version)"
echo "------------------------------------------------"

# High concurrency limits
ulimit -n 999999 2>/dev/null || true

# Start the bot
echo "[*] Starting the bot..."
./ayakashi-bot
