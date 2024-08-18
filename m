From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/44] nixos/security.pam: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:02 +0000
Message-ID: <335647.patch.430f4e9c5e56@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/430f4e9c5e5662a5c540fe1f1d8373f76fa1c5ff
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam_mount.nix | 77 +++++++++++++---------------
 1 file changed, 37 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/security/pam_mount.nix b/nixos/modules/security/pam_mount.nix
index bc0c5c5fbfbc..2915118eb7b4 100644
--- a/nixos/modules/security/pam_mount.nix
+++ b/nixos/modules/security/pam_mount.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.security.pam.mount;
 
@@ -13,23 +10,23 @@ let
     ${pkgs.lsof}/bin/lsof | ${pkgs.gnugrep}/bin/grep $MNTPT | ${pkgs.gawk}/bin/awk '{print $2}' | ${pkgs.findutils}/bin/xargs ${pkgs.util-linux}/bin/kill -$SIGNAL
   '';
 
-  anyPamMount = any (attrByPath ["pamMount"] false) (attrValues config.security.pam.services);
+  anyPamMount = lib.any (lib.attrByPath ["pamMount"] false) (lib.attrValues config.security.pam.services);
 in
 
 {
   options = {
 
     security.pam.mount = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enable PAM mount system to mount filesystems on user login.
         '';
       };
 
-      extraVolumes = mkOption {
-        type = types.listOf types.str;
+      extraVolumes = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
         description = ''
           List of volume definitions for pam_mount.
@@ -37,20 +34,20 @@ in
         '';
       };
 
-      additionalSearchPaths = mkOption {
-        type = types.listOf types.package;
+      additionalSearchPaths = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
         default = [];
-        example = literalExpression "[ pkgs.bindfs ]";
+        example = lib.literalExpression "[ pkgs.bindfs ]";
         description = ''
           Additional programs to include in the search path of pam_mount.
           Useful for example if you want to use some FUSE filesystems like bindfs.
         '';
       };
 
-      cryptMountOptions = mkOption {
-        type = types.listOf types.str;
+      cryptMountOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [ "allow_discard" ]
         '';
         description = ''
@@ -59,10 +56,10 @@ in
         '';
       };
 
-      fuseMountOptions = mkOption {
-        type = types.listOf types.str;
+      fuseMountOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
-        example = literalExpression ''
+        example = lib.literalExpression ''
           [ "nodev" "nosuid" "force-user=%(USER)" "gid=%(USERGID)" "perms=0700" "chmod-deny" "chown-deny" "chgrp-deny" ]
         '';
         description = ''
@@ -71,8 +68,8 @@ in
         '';
       };
 
-      debugLevel = mkOption {
-        type = types.int;
+      debugLevel = lib.mkOption {
+        type = lib.types.int;
         default = 0;
         example = 1;
         description = ''
@@ -82,8 +79,8 @@ in
         '';
       };
 
-      logoutWait = mkOption {
-        type = types.int;
+      logoutWait = lib.mkOption {
+        type = lib.types.int;
         default = 0;
         description = ''
           Amount of microseconds to wait until killing remaining processes after
@@ -92,40 +89,40 @@ in
         '';
       };
 
-      logoutHup = mkOption {
-        type = types.bool;
+      logoutHup = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Kill remaining processes after logout by sending a SIGHUP.
         '';
       };
 
-      logoutTerm = mkOption {
-        type = types.bool;
+      logoutTerm = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Kill remaining processes after logout by sending a SIGTERM.
         '';
       };
 
-      logoutKill = mkOption {
-        type = types.bool;
+      logoutKill = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Kill remaining processes after logout by sending a SIGKILL.
         '';
       };
 
-      createMountPoints = mkOption {
-        type = types.bool;
+      createMountPoints = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Create mountpoints for volumes if they do not exist.
         '';
       };
 
-      removeCreatedMountPoints = mkOption {
-        type = types.bool;
+      removeCreatedMountPoints = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Remove mountpoints created by pam_mount after logout. This
@@ -137,13 +134,13 @@ in
 
   };
 
-  config = mkIf (cfg.enable || anyPamMount) {
+  config = lib.mkIf (cfg.enable || anyPamMount) {
 
     environment.systemPackages = [ pkgs.pam_mount ];
     environment.etc."security/pam_mount.conf.xml" = {
       source =
         let
-          extraUserVolumes = filterAttrs (n: u: u.cryptHomeLuks != null || u.pamMount != {}) config.users.users;
+          extraUserVolumes = lib.filterAttrs (n: u: u.cryptHomeLuks != null || u.pamMount != {}) config.users.users;
           mkAttr = k: v: ''${k}="${v}"'';
           userVolumeEntry = user: let
             attrs = {
@@ -152,7 +149,7 @@ in
               mountpoint = user.home;
             } // user.pamMount;
           in
-            "<volume ${concatStringsSep " " (mapAttrsToList mkAttr attrs)} />\n";
+            "<volume ${lib.concatStringsSep " " (lib.mapAttrsToList mkAttr attrs)} />\n";
         in
          pkgs.writeText "pam_mount.conf.xml" ''
           <?xml version="1.0" encoding="utf-8" ?>
@@ -163,20 +160,20 @@ in
           <!-- if activated, requires ofl from hxtools to be present -->
           <logout wait="${toString cfg.logoutWait}" hup="${if cfg.logoutHup then "yes" else "no"}" term="${if cfg.logoutTerm then "yes" else "no"}" kill="${if cfg.logoutKill then "yes" else "no"}" />
           <!-- set PATH variable for pam_mount module -->
-          <path>${makeBinPath ([ pkgs.util-linux ] ++ cfg.additionalSearchPaths)}</path>
+          <path>${lib.makeBinPath ([ pkgs.util-linux ] ++ cfg.additionalSearchPaths)}</path>
           <!-- create mount point if not present -->
           <mkmountpoint enable="${if cfg.createMountPoints then "1" else "0"}" remove="${if cfg.removeCreatedMountPoints then "true" else "false"}" />
           <!-- specify the binaries to be called -->
           <!-- the comma in front of the options is necessary for empty options -->
-          <fusemount>${pkgs.fuse}/bin/mount.fuse %(VOLUME) %(MNTPT) -o ,${concatStringsSep "," (cfg.fuseMountOptions ++ [ "%(OPTIONS)" ])}'</fusemount>
+          <fusemount>${pkgs.fuse}/bin/mount.fuse %(VOLUME) %(MNTPT) -o ,${lib.concatStringsSep "," (cfg.fuseMountOptions ++ [ "%(OPTIONS)" ])}'</fusemount>
           <fuseumount>${pkgs.fuse}/bin/fusermount -u %(MNTPT)</fuseumount>
           <!-- the comma in front of the options is necessary for empty options -->
-          <cryptmount>${pkgs.pam_mount}/bin/mount.crypt -o ,${concatStringsSep "," (cfg.cryptMountOptions ++ [ "%(OPTIONS)" ])} %(VOLUME) %(MNTPT)</cryptmount>
+          <cryptmount>${pkgs.pam_mount}/bin/mount.crypt -o ,${lib.concatStringsSep "," (cfg.cryptMountOptions ++ [ "%(OPTIONS)" ])} %(VOLUME) %(MNTPT)</cryptmount>
           <cryptumount>${pkgs.pam_mount}/bin/umount.crypt %(MNTPT)</cryptumount>
           <pmvarrun>${pkgs.pam_mount}/bin/pmvarrun -u %(USER) -o %(OPERATION)</pmvarrun>
-          ${optionalString oflRequired "<ofl>${fake_ofl}/bin/fake_ofl %(SIGNAL) %(MNTPT)</ofl>"}
-          ${concatStrings (map userVolumeEntry (attrValues extraUserVolumes))}
-          ${concatStringsSep "\n" cfg.extraVolumes}
+          ${lib.optionalString oflRequired "<ofl>${fake_ofl}/bin/fake_ofl %(SIGNAL) %(MNTPT)</ofl>"}
+          ${lib.concatStrings (map userVolumeEntry (lib.attrValues extraUserVolumes))}
+          ${lib.concatStringsSep "\n" cfg.extraVolumes}
           </pam_mount>
           '';
     };
