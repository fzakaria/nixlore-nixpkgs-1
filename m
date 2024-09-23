From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/amazon-image: Support UEFI boot on x86
Date: Mon, 23 Sep 2024 11:11:30 +0000
Message-ID: <343939.patch.c5abaf9c806b@nixpkgs.nixlore.dev>
In-Reply-To: <343939@nixpkgs.nixlore.dev>
References: <343939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343939/commits/c5abaf9c806b35f5f9c100d3eb2262fd83870879
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitro-enabled EC2 instances all support UEFI.
Some x86 instances on AWS don't support UEFI (like the free-tier T2).
We change the image to a hybrid image and change the
AMI type to "uefi-preferred". This way machines that
support UEFI will boot into UEFI.

Making this as a first move to help us migrate to repart-based image builder
which only supports GPT Partition Tables but is a lot more maintainable.
---
 nixos/maintainers/scripts/ec2/amazon-image.nix  |  4 ++--
 nixos/modules/virtualisation/amazon-image.nix   | 13 ++++++++-----
 nixos/modules/virtualisation/amazon-options.nix |  2 +-
 3 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 9d0e7f5883e0..6c1aaabcf82e 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -14,7 +14,7 @@ let
     ;
   inherit (lib.options) literalExpression;
   cfg = config.amazonImage;
-  amiBootMode = if config.ec2.efi then "uefi" else "legacy-bios";
+  amiBootMode = if config.ec2.efi then "uefi" else "uefi-preferred";
 
 in
 {
@@ -149,7 +149,7 @@ in
         inherit (cfg) contents format name;
 
         fsType = "ext4";
-        partitionTableType = if config.ec2.efi then "efi" else "legacy+gpt";
+        partitionTableType = if config.ec2.efi then "efi" else "hybrid";
 
         diskSize = cfg.sizeMB;
 
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index e22a64a8dc49..b1ebca97dcaf 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -15,6 +15,11 @@ let
   inherit (lib) mkDefault mkIf;
   cfg = config.ec2;
 
+  # Old instances do not have an ESP as they were booted with a "legacy-bios" AMI.
+  # We do not want these instances to fail upgrading to 24.11 so we need this condition.
+  hasESP =
+    lib.versionAtLeast config.system.stateVersion "24.11" || pkgs.stdenv.hostPlatform.isAarch64;
+
 in
 {
   imports = [
@@ -29,8 +34,6 @@ in
 
   config = {
 
-    assertions = [ ];
-
     boot.growPartition = true;
 
     fileSystems."/" = mkIf (!cfg.zfs.enable) {
@@ -39,7 +42,7 @@ in
       autoResize = true;
     };
 
-    fileSystems."/boot" = mkIf (cfg.efi || cfg.zfs.enable) {
+    fileSystems."/boot" = mkIf hasESP {
       # The ZFS image uses a partition labeled ESP whether or not we're
       # booting with EFI.
       device = "/dev/disk/by-label/ESP";
@@ -68,8 +71,8 @@ in
     ];
 
     boot.loader.grub.device = if cfg.efi then "nodev" else "/dev/xvda";
-    boot.loader.grub.efiSupport = cfg.efi;
-    boot.loader.grub.efiInstallAsRemovable = cfg.efi;
+    boot.loader.grub.efiSupport = hasESP;
+    boot.loader.grub.efiInstallAsRemovable = hasESP;
     boot.loader.timeout = 1;
     boot.loader.grub.extraConfig = ''
       serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
index 1e41c1324ceb..3b0307136fd4 100644
--- a/nixos/modules/virtualisation/amazon-options.nix
+++ b/nixos/modules/virtualisation/amazon-options.nix
@@ -54,7 +54,7 @@ in
         defaultText = literalExpression "pkgs.stdenv.hostPlatform.isAarch64";
         internal = true;
         description = ''
-          Whether the EC2 instance is using EFI.
+          Whether the EC2 instance **only** supports EFI.
         '';
       };
       hvm = lib.mkOption {
