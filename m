From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/49] nixos/boot.loader.generic-extlinux-compatible: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:19 +0000
Message-ID: <369420.patch.667689d5d598@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/667689d5d598371c448a8e0362f34e9552f5b588
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../generic-extlinux-compatible/default.nix   | 29 +++++++++----------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 797f0d81f14c..075e4e0ab769 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   blCfg = config.boot.loader;
   dtCfg = config.hardware.deviceTree;
@@ -17,9 +14,9 @@ in
 {
   options = {
     boot.loader.generic-extlinux-compatible = {
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Whether to generate an extlinux-compatible configuration file
           under `/boot/extlinux.conf`.  For instance,
@@ -30,9 +27,9 @@ in
         '';
       };
 
-      useGenerationDeviceTree = mkOption {
+      useGenerationDeviceTree = lib.mkOption {
         default = true;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Whether to generate Device Tree-related directives in the
           extlinux configuration.
@@ -45,16 +42,16 @@ in
         '';
       };
 
-      configurationLimit = mkOption {
+      configurationLimit = lib.mkOption {
         default = 20;
         example = 10;
-        type = types.int;
+        type = lib.types.int;
         description = ''
           Maximum number of configurations in the boot menu.
         '';
       };
 
-      mirroredBoots = mkOption {
+      mirroredBoots = lib.mkOption {
         default = [ { path = "/boot"; } ];
         example = [
           { path = "/boot1"; }
@@ -64,9 +61,9 @@ in
           Mirror the boot configuration to multiple paths.
         '';
 
-        type = with types; listOf (submodule {
+        type = with lib.types; listOf (submodule {
           options = {
-            path = mkOption {
+            path = lib.mkOption {
               example = "/boot1";
               type = types.str;
               description = ''
@@ -78,8 +75,8 @@ in
         });
       };
 
-      populateCmd = mkOption {
-        type = types.str;
+      populateCmd = lib.mkOption {
+        type = lib.types.str;
         readOnly = true;
         description = ''
           Contains the builder command used to populate an image,
@@ -99,11 +96,11 @@ in
     installBootLoader = pkgs.writeScript "install-extlinux-conf.sh" (''
       #!${pkgs.runtimeShell}
       set -e
-    '' + flip concatMapStrings cfg.mirroredBoots (args: ''
+    '' + lib.flip lib.concatMapStrings cfg.mirroredBoots (args: ''
       ${builder} ${builderArgs} -d '${args.path}' -c "$@"
     ''));
   in
-    mkIf cfg.enable {
+    lib.mkIf cfg.enable {
       system.build.installBootLoader = installBootLoader;
       system.boot.loader.id = "generic-extlinux-compatible";
 
