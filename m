From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sd-card: enable rpi's mini uart console
Date: Thu, 25 Apr 2024 16:03:14 +0000
Message-ID: <306814.patch.5f4be41af724@nixpkgs.nixlore.dev>
In-Reply-To: <306814@nixpkgs.nixlore.dev>
References: <306814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306814/commits/5f4be41af724f157315e6f5840a7076eef28d8f0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/sd-card/sd-image-aarch64.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
index cf01005fdc8a..c059e2a35034 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
@@ -15,8 +15,14 @@
 
   # The serial ports listed here are:
   # - ttyS0: for Tegra (Jetson TX1)
+  # - ttyS1: for Raspberry Pi's mini UART
   # - ttyAMA0: for QEMU's -machine virt
-  boot.kernelParams = ["console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0"];
+  boot.kernelParams = [
+    "console=ttyS1,115200n8"
+    "console=ttyS0,115200n8"
+    "console=ttyAMA0,115200n8"
+    "console=tty0"
+  ];
 
   sdImage = {
     populateFirmwareCommands = let
