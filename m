From: "Kosyrev Serge" <kosyrev.serge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boot.initrd.luks.withIntegritySetup: optionally add integritysetup into initramfs
Date: Thu, 18 Jan 2024 22:37:15 +0000
Message-ID: <281895.patch.bdc0171eee35@nixpkgs.nixlore.dev>
In-Reply-To: <281895@nixpkgs.nixlore.dev>
References: <281895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281895/commits/bdc0171eee354484dae6ddc2ec97204fd21cd79f
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables raid1-over-integrity-over-luks.
---
 nixos/modules/system/boot/luksroot.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index b708924fb799..51c193fdded4 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -867,8 +867,8 @@ in
             type = types.lines;
             default = "";
             example = ''
-              integritysetup open /dev/sda integ-left
-              integritysetup open /dev/sdb integ-right
+              $${cryptsetup}/bin/integritysetup open /dev/sda integ-left
+              $${cryptsetup}/bin/integritysetup open /dev/sdb integ-right
               $${systemd}/bin/udevadm trigger /dev/md126
               $${systemd}/bin/udevadm settle
             '';
@@ -937,6 +937,14 @@ in
       '';
     };
 
+    boot.initrd.luks.withIntegritySetup = mkOption {
+      default = false;
+      type = types.bool;
+      description = lib.mdDoc ''
+        Include the dm-integrity's integritysetup control binary into the initramfs.
+      '';
+    };
+
     boot.initrd.luks.yubikeySupport = mkOption {
       default = false;
       type = types.bool;
@@ -1030,6 +1038,9 @@ in
     in
     mkIf (!config.boot.initrd.systemd.enable) ''
       copy_bin_and_libs ${pkgs.cryptsetup}/bin/cryptsetup
+      ${optionalString luks.withIntegritySetup ''
+        copy_bin_and_libs ${pkgs.cryptsetup}/bin/integritysetup
+        ''}
       copy_bin_and_libs ${askPass}/bin/cryptsetup-askpass
       sed -i s,/bin/sh,$out/bin/sh, $out/bin/cryptsetup-askpass
 
