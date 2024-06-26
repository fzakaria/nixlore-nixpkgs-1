From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add kernel support for broadcom bluetooth hci_serial
Date: Wed, 26 Jun 2024 22:42:18 +0000
Message-ID: <322765.patch.7c533ee59e72@nixpkgs.nixlore.dev>
In-Reply-To: <322765@nixpkgs.nixlore.dev>
References: <322765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322765/commits/7c533ee59e724a107b019adc064d536ffea32200
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add out-of-the-box support for Broadcom Bluetooth HCI_SERIAL Interface, will unlock on-board Bluetooth for a lot of Devices, eg. may Apple MacBook Air/Pro Intel Series (tested on MacBookPro14,1)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 551d4cffbb92..ca098c493a4a 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1011,12 +1011,15 @@ let
       SERIAL_DEV_CTRL_TTYPORT = yes; # enables support for TTY serial devices
 
       BT_HCIBTUSB_MTK = whenAtLeast "5.3" yes; # MediaTek protocol support
-      BT_HCIUART_QCA = yes; # Qualcomm Atheros protocol support
-      BT_HCIUART_SERDEV = yes; # required by BT_HCIUART_QCA
+
       BT_HCIUART = module; # required for BT devices with serial port interface (QCA6390)
-      BT_HCIUART_BCSP = option yes;
+      BT_HCIUART_BCM = option yes; # Broadcom Bluetooth support
+      BT_HCIUART_BCSP = option yes; # CSR BlueCore support
+      BT_HCIUART_QCA = yes; # Qualcomm Atheros support
+      BT_HCIUART_SERDEV = yes; # required by BT_HCIUART_QCA
       BT_HCIUART_H4   = option yes; # UART (H4) protocol support
-      BT_HCIUART_LL   = option yes;
+      BT_HCIUART_LL   = option yes; # Texas Instruments BRF
+
       BT_RFCOMM_TTY   = option yes; # RFCOMM TTY support
       BT_QCA = module; # enables QCA6390 bluetooth
 
