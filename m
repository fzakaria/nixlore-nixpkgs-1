From: "Vincent Bernat" <vincent@bernat.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd-image-aarch64: add serial support for many Amlogic boards
Date: Wed, 29 Jan 2025 22:07:53 +0000
Message-ID: <377828.patch.16ca5169251a@nixpkgs.nixlore.dev>
In-Reply-To: <377828@nixpkgs.nixlore.dev>
References: <377828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377828/commits/16ca5169251a614bf5a92421a36527ab00eef3cd
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boards released before Linux 6.6 are using ttyAML0 as a serial port
instead of ttyS0. This includes for example the boards based on the
S905X SOC.
---
 nixos/modules/installer/sd-card/sd-image-aarch64.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
index 20949b394f7d..5ac344b7f9e9 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
@@ -14,9 +14,10 @@
   boot.consoleLogLevel = lib.mkDefault 7;
 
   # The serial ports listed here are:
-  # - ttyS0: for Tegra (Jetson TX1)
+  # - ttyS0: many boards
   # - ttyAMA0: for QEMU's -machine virt
-  boot.kernelParams = ["console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0"];
+  # - ttyAML0: older Amlogic boards
+  boot.kernelParams = ["console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=ttyAML0,115200n8" "console=tty0"];
 
   sdImage = {
     populateFirmwareCommands = let
