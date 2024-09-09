From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/overlayfs: format
Date: Mon, 09 Sep 2024 12:16:53 +0000
Message-ID: <340763.patch.cba277a1dcd8@nixpkgs.nixlore.dev>
In-Reply-To: <340763@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763/commits/cba277a1dcd82e872c75794e4b593dea84520575
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/overlayfs.nix | 191 ++++++++++--------
 1 file changed, 104 insertions(+), 87 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
index bc1840f9a96a..7a2ddab96dca 100644
--- a/nixos/modules/tasks/filesystems/overlayfs.nix
+++ b/nixos/modules/tasks/filesystems/overlayfs.nix
@@ -1,17 +1,29 @@
-{ config, lib, pkgs, utils, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
 
 let
   # The scripted initrd contains some magic to add the prefix to the
   # paths just in time, so we don't add it here.
-  sysrootPrefix = fs:
-    if config.boot.initrd.systemd.enable && fs.overlay.useStage1BaseDirectories && (utils.fsNeededForBoot fs) then
+  sysrootPrefix =
+    fs:
+    if
+      config.boot.initrd.systemd.enable
+      && fs.overlay.useStage1BaseDirectories
+      && (utils.fsNeededForBoot fs)
+    then
       "/sysroot"
     else
       "";
 
   # Returns a service that creates the required directories before the mount is
   # created.
-  preMountService = _name: fs:
+  preMountService =
+    _name: fs:
     let
       prefix = sysrootPrefix fs;
 
@@ -21,106 +33,111 @@ let
       upperdir = prefix + fs.overlay.upperdir;
       workdir = prefix + fs.overlay.workdir;
     in
-    lib.mkIf (fs.overlay.upperdir != null)
-      {
-        "rw-${escapedMountpoint}" = {
-          requiredBy = [ mountUnit ];
-          before = [ mountUnit ];
-          unitConfig = {
-            DefaultDependencies = false;
-            RequiresMountsFor = "${upperdir} ${workdir}";
-          };
-          serviceConfig = {
-            Type = "oneshot";
-            ExecStart = "${pkgs.coreutils}/bin/mkdir -p -m 0755 ${upperdir} ${workdir}";
-          };
+    lib.mkIf (fs.overlay.upperdir != null) {
+      "rw-${escapedMountpoint}" = {
+        requiredBy = [ mountUnit ];
+        before = [ mountUnit ];
+        unitConfig = {
+          DefaultDependencies = false;
+          RequiresMountsFor = "${upperdir} ${workdir}";
+        };
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "${pkgs.coreutils}/bin/mkdir -p -m 0755 ${upperdir} ${workdir}";
         };
       };
+    };
 
-  overlayOpts = { config, ... }: {
-
-    options.overlay = {
+  overlayOpts =
+    {
+      config,
+      ...
+    }:
+    {
+      options.overlay = {
+        lowerdir = lib.mkOption {
+          type = with lib.types; nullOr (nonEmptyListOf (either str pathInStore));
+          default = null;
+          description = ''
+            The list of path(s) to the lowerdir(s).
+
+            To create a writable overlay, you MUST provide an `upperdir` and a
+            `workdir`.
+
+            You can create a read-only overlay when you provide multiple (at
+            least 2!) lowerdirs and neither an `upperdir` nor a `workdir`.
+          '';
+        };
 
-      lowerdir = lib.mkOption {
-        type = with lib.types; nullOr (nonEmptyListOf (either str pathInStore));
-        default = null;
-        description = ''
-          The list of path(s) to the lowerdir(s).
+        upperdir = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          description = ''
+            The path to the upperdir.
 
-          To create a writable overlay, you MUST provide an `upperdir` and a
-          `workdir`.
+            If this is null, a read-only overlay is created using the lowerdir.
 
-          You can create a read-only overlay when you provide multiple (at
-          least 2!) lowerdirs and neither an `upperdir` nor a `workdir`.
-        '';
-      };
+            If the filesystem is `neededForBoot`, this will be prefixed with `/sysroot`,
+            unless `useStage1BaseDirectories` is set to `true`.
 
-      upperdir = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        default = null;
-        description = ''
-          The path to the upperdir.
+            If you set this to some value you MUST also set `workdir`.
+          '';
+        };
 
-          If this is null, a read-only overlay is created using the lowerdir.
+        workdir = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          description = ''
+            The path to the workdir.
 
-          If the filesystem is `neededForBoot`, this will be prefixed with `/sysroot`,
-          unless `useStage1BaseDirectories` is set to `true`.
+            If the filesystem is `neededForBoot`, this will be prefixed with `/sysroot`,
+            unless `useStage1BaseDirectories` is set to `true`.
 
-          If you set this to some value you MUST also set `workdir`.
-        '';
-      };
+            This MUST be set if you set `upperdir`.
+          '';
+        };
 
-      workdir = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        default = null;
-        description = ''
-          The path to the workdir.
+        useStage1BaseDirectories = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = ''
+            If enabled, `lowerdir`, `upperdir` and `workdir` will be prefixed with `/sysroot`.
 
-          If the filesystem is `neededForBoot`, this will be prefixed with `/sysroot`,
-          unless `useStage1BaseDirectories` is set to `true`.
+            Disabling this can be useful to create an overlay over directories which aren't on the real root.
 
-          This MUST be set if you set `upperdir`.
-        '';
+            Disabling this does not work with the scripted (i.e. non-systemd) initrd.
+          '';
+        };
       };
 
-      useStage1BaseDirectories = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = ''
-          If enabled, `lowerdir`, `upperdir` and `workdir` will be prefixed with `/sysroot`.
-
-          Disabling this can be useful to create an overlay over directories which aren't on the real root.
-
-          Disabling this does not work with the scripted (i.e. non-systemd) initrd.
-        '';
+      config = lib.mkIf (config.overlay.lowerdir != null) {
+        fsType = "overlay";
+        device = lib.mkDefault "overlay";
+        depends = map (x: "${x}") (
+          config.overlay.lowerdir
+          ++ lib.optionals (config.overlay.upperdir != null) [
+            config.overlay.upperdir
+            config.overlay.workdir
+          ]
+        );
+
+        options =
+          let
+            prefix = sysrootPrefix config;
+
+            lowerdir = map (s: prefix + s) config.overlay.lowerdir;
+            upperdir = prefix + config.overlay.upperdir;
+            workdir = prefix + config.overlay.workdir;
+          in
+          [
+            "lowerdir=${lib.concatStringsSep ":" lowerdir}"
+          ]
+          ++ lib.optionals (config.overlay.upperdir != null) [
+            "upperdir=${upperdir}"
+            "workdir=${workdir}"
+          ];
       };
     };
-
-    config = lib.mkIf (config.overlay.lowerdir != null) {
-      fsType = "overlay";
-      device = lib.mkDefault "overlay";
-      depends = map (x: "${x}") (config.overlay.lowerdir ++ lib.optionals (config.overlay.upperdir != null) [
-        config.overlay.upperdir
-        config.overlay.workdir
-      ]);
-
-      options =
-        let
-          prefix = sysrootPrefix config;
-
-          lowerdir = map (s: prefix + s) config.overlay.lowerdir;
-          upperdir = prefix + config.overlay.upperdir;
-          workdir = prefix + config.overlay.workdir;
-        in
-        [
-          "lowerdir=${lib.concatStringsSep ":" lowerdir}"
-        ] ++ lib.optionals (config.overlay.upperdir != null) [
-          "upperdir=${upperdir}"
-          "workdir=${workdir}"
-        ];
-    };
-
-  };
 in
 
 {
