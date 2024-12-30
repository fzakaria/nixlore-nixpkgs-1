From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/49] nixos/systemd.tmpfiles: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:28 +0000
Message-ID: <369420.patch.d74b6a3b8d36@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/d74b6a3b8d360689c84f39a404b19dc1db1b41eb
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/systemd/tmpfiles.nix  | 67 +++++++++----------
 1 file changed, 32 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 10d58dc0c706..2885ace4a2a4 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -1,13 +1,10 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.systemd.tmpfiles;
   initrdCfg = config.boot.initrd.systemd.tmpfiles;
   systemd = config.systemd.package;
 
-  attrsWith' = placeholder: elemType: types.attrsWith {
+  attrsWith' = placeholder: elemType: lib.types.attrsWith {
     inherit elemType placeholder;
   };
 
@@ -29,9 +26,9 @@ let
       };
     };
     default = {};
-    type = attrsWith' "config-name" (attrsWith' "tmpfiles-type" (attrsWith' "path" (types.submodule ({ name, config, ... }: {
-      options.type = mkOption {
-        type = types.str;
+    type = attrsWith' "config-name" (attrsWith' "tmpfiles-type" (attrsWith' "path" (lib.types.submodule ({ name, config, ... }: {
+      options.type = lib.mkOption {
+        type = lib.types.str;
         default = name;
         example = "d";
         description = ''
@@ -45,16 +42,16 @@ let
           <https://www.freedesktop.org/software/systemd/man/tmpfiles.d>
         '';
       };
-      options.mode = mkOption {
-        type = types.str;
+      options.mode = lib.mkOption {
+        type = lib.types.str;
         default = "-";
         example = "0755";
         description = ''
           The file access mode to use when creating this file or directory.
         '';
       };
-      options.user = mkOption {
-        type = types.str;
+      options.user = lib.mkOption {
+        type = lib.types.str;
         default = "-";
         example = "root";
         description = ''
@@ -66,8 +63,8 @@ let
           invokes systemd-tmpfiles is used.
         '';
       };
-      options.group = mkOption {
-        type = types.str;
+      options.group = lib.mkOption {
+        type = lib.types.str;
         default = "-";
         example = "root";
         description = ''
@@ -79,8 +76,8 @@ let
           invokes systemd-tmpfiles is used.
         '';
       };
-      options.age = mkOption {
-        type = types.str;
+      options.age = lib.mkOption {
+        type = lib.types.str;
         default = "-";
         example = "10d";
         description = ''
@@ -92,8 +89,8 @@ let
           If set to `"-"` no automatic clean-up is done.
         '';
       };
-      options.argument = mkOption {
-        type = types.str;
+      options.argument = lib.mkOption {
+        type = lib.types.str;
         default = "";
         example = "";
         description = ''
@@ -113,18 +110,18 @@ let
   '';
 
   # generates a list of tmpfiles.d rules from the attrs (paths) under tmpfiles.settings.<name>
-  pathsToRules = mapAttrsToList (path: types:
-    concatStrings (
-      mapAttrsToList (_type: settingsEntryToRule path) types
+  pathsToRules = lib.mapAttrsToList (path: types:
+    lib.concatStrings (
+      lib.mapAttrsToList (_type: settingsEntryToRule path) types
     )
   );
 
-  mkRuleFileContent = paths: concatStrings (pathsToRules paths);
+  mkRuleFileContent = paths: lib.concatStrings (pathsToRules paths);
 in
 {
   options = {
-    systemd.tmpfiles.rules = mkOption {
-      type = types.listOf types.str;
+    systemd.tmpfiles.rules = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [];
       example = [ "d /tmp 1777 root root 10d" ];
       description = ''
@@ -135,9 +132,9 @@ in
       '';
     };
 
-    systemd.tmpfiles.settings = mkOption settingsOption;
+    systemd.tmpfiles.settings = lib.mkOption settingsOption;
 
-    boot.initrd.systemd.tmpfiles.settings = mkOption (settingsOption // {
+    boot.initrd.systemd.tmpfiles.settings = lib.mkOption (settingsOption // {
       description = ''
         Similar to {option}`systemd.tmpfiles.settings` but the rules are
         only applied by systemd-tmpfiles before `initrd-switch-root.target`.
@@ -146,11 +143,11 @@ in
       '';
     });
 
-    systemd.tmpfiles.packages = mkOption {
-      type = types.listOf types.package;
+    systemd.tmpfiles.packages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
       default = [];
-      example = literalExpression "[ pkgs.lvm2 ]";
-      apply = map getLib;
+      example = lib.literalExpression "[ pkgs.lvm2 ]";
+      apply = map lib.getLib;
       description = ''
         List of packages containing {command}`systemd-tmpfiles` rules.
 
@@ -241,8 +238,8 @@ in
               exit 1
             )
           done
-        '' + concatMapStrings (name: optionalString (hasPrefix "tmpfiles.d/" name) ''
-          rm -f $out/${removePrefix "tmpfiles.d/" name}
+        '' + lib.concatMapStrings (name: lib.optionalString (lib.hasPrefix "tmpfiles.d/" name) ''
+          rm -f $out/${lib.removePrefix "tmpfiles.d/" name}
         '') config.system.build.etc.passthru.targets;
       }) + "/*";
       "mtab" = {
@@ -277,10 +274,10 @@ in
           # This file is created automatically and should not be modified.
           # Please change the option ‘systemd.tmpfiles.rules’ instead.
 
-          ${concatStringsSep "\n" cfg.rules}
+          ${lib.concatStringsSep "\n" cfg.rules}
         '';
       })
-    ] ++ (mapAttrsToList (name: paths:
+    ] ++ (lib.mapAttrsToList (name: paths:
       pkgs.writeTextDir "lib/tmpfiles.d/${name}.conf" (mkRuleFileContent paths)
     ) cfg.settings);
 
@@ -347,9 +344,9 @@ in
 
       };
 
-      contents."/etc/tmpfiles.d" = mkIf (initrdCfg.settings != { }) {
+      contents."/etc/tmpfiles.d" = lib.mkIf (initrdCfg.settings != { }) {
         source = pkgs.linkFarm "initrd-tmpfiles.d" (
-          mapAttrsToList
+          lib.mapAttrsToList
             (name: paths: {
               name = "${name}.conf";
               path = pkgs.writeText "${name}.conf" (mkRuleFileContent paths);
