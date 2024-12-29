From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/47] nixos/activation: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:53 +0000
Message-ID: <369234.patch.443233593ac1@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/443233593ac1ba8bd79df80d474d7e337bceb0b2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 103 +++++++++---------
 1 file changed, 50 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 47868a6862ff..e24db5662f6c 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   systemBuilder =
     ''
@@ -37,9 +34,9 @@ let
 
       cp "$extraDependenciesPath" "$out/extra-dependencies"
 
-      ${optionalString (!config.boot.isContainer && config.boot.bootspec.enable) ''
+      ${lib.optionalString (!config.boot.isContainer && config.boot.bootspec.enable) ''
         ${config.boot.bootspec.writer}
-        ${optionalString config.boot.bootspec.enableValidation
+        ${lib.optionalString config.boot.bootspec.enableValidation
           ''${config.boot.bootspec.validator} "$out/${config.boot.bootspec.filename}"''}
       ''}
 
@@ -67,11 +64,11 @@ let
 
   # Handle assertions and warnings
 
-  failedAssertions = map (x: x.message) (filter (x: !x.assertion) config.assertions);
+  failedAssertions = map (x: x.message) (lib.filter (x: !x.assertion) config.assertions);
 
   baseSystemAssertWarn = if failedAssertions != []
-    then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
-    else showWarnings config.warnings baseSystem;
+    then throw "\nFailed assertions:\n${lib.concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
+    else lib.showWarnings config.warnings baseSystem;
 
   # Replace runtime dependencies
   system = let inherit (config.system.replaceDependencies) replacements cutoffPackages; in
@@ -100,15 +97,15 @@ in
 {
   imports = [
     ../build.nix
-    (mkRemovedOptionModule [ "nesting" "clone" ] "Use `specialisation.«name» = { inheritParentConfig = true; configuration = { ... }; }` instead.")
-    (mkRemovedOptionModule [ "nesting" "children" ] "Use `specialisation.«name».configuration = { ... }` instead.")
-    (mkRenamedOptionModule [ "system" "forbiddenDependenciesRegex" ] [ "system" "forbiddenDependenciesRegexes" ])
-    (mkRenamedOptionModule [ "system" "replaceRuntimeDependencies" ] [ "system" "replaceDependencies" "replacements" ])
+    (lib.mkRemovedOptionModule [ "nesting" "clone" ] "Use `specialisation.«name» = { inheritParentConfig = true; configuration = { ... }; }` instead.")
+    (lib.mkRemovedOptionModule [ "nesting" "children" ] "Use `specialisation.«name».configuration = { ... }` instead.")
+    (lib.mkRenamedOptionModule [ "system" "forbiddenDependenciesRegex" ] [ "system" "forbiddenDependenciesRegexes" ])
+    (lib.mkRenamedOptionModule [ "system" "replaceRuntimeDependencies" ] [ "system" "replaceDependencies" "replacements" ])
   ];
 
   options = {
 
-    system.boot.loader.id = mkOption {
+    system.boot.loader.id = lib.mkOption {
       internal = true;
       default = "";
       description = ''
@@ -116,28 +113,28 @@ in
       '';
     };
 
-    system.boot.loader.kernelFile = mkOption {
+    system.boot.loader.kernelFile = lib.mkOption {
       internal = true;
       default = pkgs.stdenv.hostPlatform.linux-kernel.target;
-      defaultText = literalExpression "pkgs.stdenv.hostPlatform.linux-kernel.target";
-      type = types.str;
+      defaultText = lib.literalExpression "pkgs.stdenv.hostPlatform.linux-kernel.target";
+      type = lib.types.str;
       description = ''
         Name of the kernel file to be passed to the bootloader.
       '';
     };
 
-    system.boot.loader.initrdFile = mkOption {
+    system.boot.loader.initrdFile = lib.mkOption {
       internal = true;
       default = "initrd";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         Name of the initrd file to be passed to the bootloader.
       '';
     };
 
     system.build = {
-      toplevel = mkOption {
-        type = types.package;
+      toplevel = lib.mkOption {
+        type = lib.types.package;
         readOnly = true;
         description = ''
           This option contains the store path that typically represents a NixOS system.
@@ -148,8 +145,8 @@ in
     };
 
 
-    system.copySystemConfiguration = mkOption {
-      type = types.bool;
+    system.copySystemConfiguration = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         If enabled, copies the NixOS configuration file
@@ -160,8 +157,8 @@ in
       '';
     };
 
-    system.systemBuilderCommands = mkOption {
-      type = types.lines;
+    system.systemBuilderCommands = lib.mkOption {
+      type = lib.types.lines;
       internal = true;
       default = "";
       description = ''
@@ -169,8 +166,8 @@ in
       '';
     };
 
-    system.systemBuilderArgs = mkOption {
-      type = types.attrsOf types.unspecified;
+    system.systemBuilderArgs = lib.mkOption {
+      type = lib.types.attrsOf lib.types.unspecified;
       internal = true;
       default = {};
       description = ''
@@ -178,18 +175,18 @@ in
       '';
     };
 
-    system.forbiddenDependenciesRegexes = mkOption {
+    system.forbiddenDependenciesRegexes = lib.mkOption {
       default = [];
       example = ["-dev$"];
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       description = ''
         POSIX Extended Regular Expressions that match store paths that
         should not appear in the system closure, with the exception of {option}`system.extraDependencies`, which is not checked.
       '';
     };
 
-    system.extraSystemBuilderCmds = mkOption {
-      type = types.lines;
+    system.extraSystemBuilderCmds = lib.mkOption {
+      type = lib.types.lines;
       internal = true;
       default = "";
       description = ''
@@ -197,8 +194,8 @@ in
       '';
     };
 
-    system.extraDependencies = mkOption {
-      type = types.listOf types.pathInStore;
+    system.extraDependencies = lib.mkOption {
+      type = lib.types.listOf lib.types.pathInStore;
       default = [];
       description = ''
         A list of paths that should be included in the system
@@ -210,8 +207,8 @@ in
       '';
     };
 
-    system.checks = mkOption {
-      type = types.listOf types.package;
+    system.checks = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
       default = [];
       description = ''
         Packages that are added as dependencies of the system's build, usually
@@ -223,23 +220,23 @@ in
     };
 
     system.replaceDependencies = {
-      replacements = mkOption {
+      replacements = lib.mkOption {
         default = [];
         example = lib.literalExpression "[ ({ oldDependency = pkgs.openssl; newDependency = pkgs.callPackage /path/to/openssl { }; }) ]";
-        type = types.listOf (types.submodule (
+        type = lib.types.listOf (lib.types.submodule (
           { ... }: {
             imports = [
-              (mkRenamedOptionModule [ "original" ] [ "oldDependency" ])
-              (mkRenamedOptionModule [ "replacement" ] [ "newDependency" ])
+              (lib.mkRenamedOptionModule [ "original" ] [ "oldDependency" ])
+              (lib.mkRenamedOptionModule [ "replacement" ] [ "newDependency" ])
             ];
 
-            options.oldDependency = mkOption {
-              type = types.package;
+            options.oldDependency = lib.mkOption {
+              type = lib.types.package;
               description = "The original package to override.";
             };
 
-            options.newDependency = mkOption {
-              type = types.package;
+            options.newDependency = lib.mkOption {
+              type = lib.types.package;
               description = "The replacement package.";
             };
           })
@@ -254,10 +251,10 @@ in
         '';
       };
 
-      cutoffPackages = mkOption {
+      cutoffPackages = lib.mkOption {
         default = [ config.system.build.initialRamdisk ];
-        defaultText = literalExpression "[ config.system.build.initialRamdisk ]";
-        type = types.listOf types.package;
+        defaultText = lib.literalExpression "[ config.system.build.initialRamdisk ]";
+        type = lib.types.listOf lib.types.package;
         description = ''
           Packages to which no replacements should be applied.
           The initrd is matched by default, because its structure renders the replacement process ineffective and prone to breakage.
@@ -265,13 +262,13 @@ in
       };
     };
 
-    system.name = mkOption {
-      type = types.str;
+    system.name = lib.mkOption {
+      type = lib.types.str;
       default =
         if config.networking.hostName == ""
         then "unnamed"
         else config.networking.hostName;
-      defaultText = literalExpression ''
+      defaultText = lib.literalExpression ''
         if config.networking.hostName == ""
         then "unnamed"
         else config.networking.hostName;
@@ -284,8 +281,8 @@ in
       '';
     };
 
-    system.includeBuildDependencies = mkOption {
-      type = types.bool;
+    system.includeBuildDependencies = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to include the build closure of the whole system in
@@ -317,12 +314,12 @@ in
     ];
 
     system.extraSystemBuilderCmds =
-      optionalString
+      lib.optionalString
         config.system.copySystemConfiguration
         ''ln -s '${import ../../../lib/from-env.nix "NIXOS_CONFIG" <nixos-config>}' \
             "$out/configuration.nix"
         '' +
-      optionalString
+      lib.optionalString
         (config.system.forbiddenDependenciesRegexes != []) (lib.concatStringsSep "\n" (map (regex: ''
           if [[ ${regex} != "" && -n $closureInfo ]]; then
             if forbiddenPaths="$(grep -E -- "${regex}" $closureInfo/store-paths)"; then
@@ -351,7 +348,7 @@ in
       # In fact, using them runs the risk of accidentally adding unneeded paths
       # to the system closure, which defeats the purpose of the `system.checks`
       # option, as opposed to `system.extraDependencies`.
-      passedChecks = concatStringsSep " " config.system.checks;
+      passedChecks = lib.concatStringsSep " " config.system.checks;
     }
     // lib.optionalAttrs (config.system.forbiddenDependenciesRegexes != []) {
       closureInfo = pkgs.closureInfo { rootPaths = [
