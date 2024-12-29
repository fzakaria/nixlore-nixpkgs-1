From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/47] nixos/boot.initrd.supportedFilesystems.vfat: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:57 +0000
Message-ID: <369234.patch.89b39d7b7a22@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/89b39d7b7a22c135174bd8c5da7d9d04d34f2819
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/vfat.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/vfat.nix b/nixos/modules/tasks/filesystems/vfat.nix
index 6ad032b580c8..4a75924fd0e5 100644
--- a/nixos/modules/tasks/filesystems/vfat.nix
+++ b/nixos/modules/tasks/filesystems/vfat.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   inInitrd = config.boot.initrd.supportedFilesystems.vfat or false;
@@ -14,25 +11,25 @@ let
 in
 
 {
-  config = mkIf (config.boot.supportedFilesystems.vfat or false) {
+  config = lib.mkIf (config.boot.supportedFilesystems.vfat or false) {
 
     system.fsPackages = [
       pkgs.dosfstools
       pkgs.mtools
     ];
 
-    boot.initrd.kernelModules = mkIf inInitrd [
+    boot.initrd.kernelModules = lib.mkIf inInitrd [
       "vfat"
       "nls_cp437"
       "nls_iso8859-1"
     ];
 
-    boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
+    boot.initrd.extraUtilsCommands = lib.mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
       copy_bin_and_libs ${pkgs.dosfstools}/sbin/dosfsck
       ln -sv dosfsck $out/bin/fsck.vfat
     '';
 
-    boot.initrd.systemd.initrdBin = mkIf inInitrd [ pkgs.dosfstools ];
+    boot.initrd.systemd.initrdBin = lib.mkIf inInitrd [ pkgs.dosfstools ];
 
   };
 }
