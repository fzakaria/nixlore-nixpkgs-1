From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/47] nixos/boot.initrd.supportedFilesystems.xfs: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:58 +0000
Message-ID: <369234.patch.b31d79b01111@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/b31d79b011114570c38a63aac5517eda290e7ca9
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/xfs.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/xfs.nix b/nixos/modules/tasks/filesystems/xfs.nix
index 0938f677b915..f1c2971faff5 100644
--- a/nixos/modules/tasks/filesystems/xfs.nix
+++ b/nixos/modules/tasks/filesystems/xfs.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   inInitrd = config.boot.initrd.supportedFilesystems.xfs or false;
@@ -14,25 +11,25 @@ let
 in
 
 {
-  config = mkIf (config.boot.supportedFilesystems.xfs or false) {
+  config = lib.mkIf (config.boot.supportedFilesystems.xfs or false) {
 
     system.fsPackages = [ pkgs.xfsprogs.bin ];
 
-    boot.initrd.availableKernelModules = mkIf inInitrd [
+    boot.initrd.availableKernelModules = lib.mkIf inInitrd [
       "xfs"
       "crc32c"
     ];
 
-    boot.initrd.extraUtilsCommands = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
+    boot.initrd.extraUtilsCommands = lib.mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
       copy_bin_and_libs ${pkgs.xfsprogs.bin}/bin/fsck.xfs
       copy_bin_and_libs ${pkgs.xfsprogs.bin}/bin/xfs_repair
     '';
 
     # Trick just to set 'sh' after the extraUtils nuke-refs.
-    boot.initrd.extraUtilsCommandsTest = mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
+    boot.initrd.extraUtilsCommandsTest = lib.mkIf (inInitrd && !config.boot.initrd.systemd.enable) ''
       sed -i -e 's,^#!.*,#!'$out/bin/sh, $out/bin/fsck.xfs
     '';
 
-    boot.initrd.systemd.initrdBin = mkIf inInitrd [ pkgs.xfsprogs.bin ];
+    boot.initrd.systemd.initrdBin = lib.mkIf inInitrd [ pkgs.xfsprogs.bin ];
   };
 }
