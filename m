From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] nixos/environment.paths: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:31 +0000
Message-ID: <335603.patch.d6666338463e@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/d6666338463e9c33c741b93d076dc6d915a2cecf
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix | 36 +++++++++++++---------------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index 83353761b7b8..6757078dbd9f 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -1,13 +1,9 @@
 # This module defines the packages that appear in
 # /run/current-system/sw.
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
-  requiredPackages = map (pkg: setPrio ((pkg.meta.priority or lib.meta.defaultPriority) + 3) pkg)
+  requiredPackages = map (pkg: lib.setPrio ((pkg.meta.priority or lib.meta.defaultPriority) + 3) pkg)
     [ pkgs.acl
       pkgs.attr
       pkgs.bashInteractive # bash with ncurses support
@@ -48,9 +44,9 @@ let
     ];
   defaultPackages =
     map
-      (n: let pkg = pkgs.${n}; in setPrio ((pkg.meta.priority or lib.meta.defaultPriority) + 3) pkg)
+      (n: let pkg = pkgs.${n};in lib.setPrio ((pkg.meta.priority or lib.meta.defaultPriority) + 3) pkg)
       defaultPackageNames;
-  defaultPackagesText = "[ ${concatMapStringsSep " " (n: "pkgs.${n}") defaultPackageNames } ]";
+  defaultPackagesText = "[ ${lib.concatMapStringsSep " " (n: "pkgs.${n}") defaultPackageNames } ]";
 
 in
 
@@ -59,10 +55,10 @@ in
 
     environment = {
 
-      systemPackages = mkOption {
-        type = types.listOf types.package;
+      systemPackages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
         default = [];
-        example = literalExpression "[ pkgs.firefox pkgs.thunderbird ]";
+        example = lib.literalExpression "[ pkgs.firefox pkgs.thunderbird ]";
         description = ''
           The set of packages that appear in
           /run/current-system/sw.  These packages are
@@ -74,10 +70,10 @@ in
         '';
       };
 
-      defaultPackages = mkOption {
-        type = types.listOf types.package;
+      defaultPackages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
         default = defaultPackages;
-        defaultText = literalMD ''
+        defaultText = lib.literalMD ''
           these packages, with their `meta.priority` numerically increased
           (thus lowering their installation priority):
 
@@ -97,8 +93,8 @@ in
         '';
       };
 
-      pathsToLink = mkOption {
-        type = types.listOf types.str;
+      pathsToLink = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         # Note: We need `/lib' to be among `pathsToLink' for NSS modules
         # to work.
         default = [];
@@ -106,8 +102,8 @@ in
         description = "List of directories to be symlinked in {file}`/run/current-system/sw`.";
       };
 
-      extraOutputsToInstall = mkOption {
-        type = types.listOf types.str;
+      extraOutputsToInstall = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "dev" "info" ];
         description = ''
@@ -119,8 +115,8 @@ in
         '';
       };
 
-      extraSetup = mkOption {
-        type = types.lines;
+      extraSetup = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = "Shell fragments to be run after the system environment has been created. This should only be used for things that need to modify the internals of the environment, e.g. generating MIME caches. The environment being built can be accessed at $out.";
       };
@@ -129,7 +125,7 @@ in
 
     system = {
 
-      path = mkOption {
+      path = lib.mkOption {
         internal = true;
         description = ''
           The packages you want in the boot environment.
