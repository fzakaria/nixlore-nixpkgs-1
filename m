From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnfc: Use autotools to build, fix broken darwin support
Date: Sun, 02 Feb 2025 14:39:56 +0000
Message-ID: <378841.patch.bd67428b38dd@nixpkgs.nixlore.dev>
In-Reply-To: <378841@nixpkgs.nixlore.dev>
References: <378841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378841/commits/bd67428b38dd9548f0b7849ce1072f80dae72320
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this the following error occurs on real device like PN532:

```
$ LIBNFC_DEVICE=pn532_uart:/dev/tty.usbserial-110 nfc-list
nfc-list uses libnfc 1.8.0
error	libnfc.bus.uart	Unable to set serial port speed to 115200 baud. Speed value must be one of those defined in termios(3).
error	libnfc.driver.pn532_uart	pn53x_check_communication error
nfc-list: ERROR: Unable to open NFC device: pn532_uart:/dev/tty.usbserial-110
```
---
 pkgs/by-name/li/libnfc/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libnfc/package.nix b/pkgs/by-name/li/libnfc/package.nix
index 1d7560d9e1c5..c6a4100f4bec 100644
--- a/pkgs/by-name/li/libnfc/package.nix
+++ b/pkgs/by-name/li/libnfc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libusb-compat-0_1,
   readline,
-  cmake,
+  autoreconfHook,
   pkg-config,
 }:
 
@@ -20,22 +20,29 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    cmake
+    # Note: Use autotools instead of cmake to build for darwin.
+    # When built with cmake, the following error occurs on real device like PN532:
+    # ```
+    # $ LIBNFC_DEVICE=pn532_uart:/dev/tty.usbserial-110 nfc-list
+    # nfc-list uses libnfc 1.8.0
+    # error       libnfc.bus.uart Unable to set serial port speed to 115200 baud. Speed value must be one of those defined in termios(3).
+    # error       libnfc.driver.pn532_uart        pn53x_check_communication error
+    # nfc-list: ERROR: Unable to open NFC device: pn532_uart:/dev/tty.usbserial-110
+    # ```
+    autoreconfHook
     pkg-config
   ];
 
   buildInputs = [
-    libusb-compat-0_1
     readline
   ];
 
-  configureFlags = [
-    "sysconfdir=/etc"
+  propagatedBuildInputs = [
+    libusb-compat-0_1
   ];
 
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DLIBNFC_DRIVER_PN532_I2C=OFF"
-    "-DLIBNFC_DRIVER_PN532_SPI=OFF"
+  configureFlags = [
+    "sysconfdir=/etc"
   ];
 
   meta = with lib; {
