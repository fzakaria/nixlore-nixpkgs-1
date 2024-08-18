From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] nixos/services.snapraid: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:29 +0000
Message-ID: <335631.patch.48d46271cb41@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/48d46271cb4162d10ed2e19332d28c7ce24a6ef5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/snapraid.nix | 45 ++++++++++------------
 1 file changed, 21 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/backup/snapraid.nix b/nixos/modules/services/backup/snapraid.nix
index a621c9f62ff7..02dabce18811 100644
--- a/nixos/modules/services/backup/snapraid.nix
+++ b/nixos/modules/services/backup/snapraid.nix
@@ -1,18 +1,15 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let cfg = config.services.snapraid;
 in
 {
   imports = [
     # Should have never been on the top-level.
-    (mkRenamedOptionModule [ "snapraid" ] [ "services" "snapraid" ])
+    (lib.mkRenamedOptionModule [ "snapraid" ] [ "services" "snapraid" ])
   ];
 
-  options.services.snapraid = with types; {
-    enable = mkEnableOption "SnapRAID";
-    dataDisks = mkOption {
+  options.services.snapraid = with lib.types; {
+    enable = lib.mkEnableOption "SnapRAID";
+    dataDisks = lib.mkOption {
       default = { };
       example = {
         d1 = "/mnt/disk1/";
@@ -22,7 +19,7 @@ in
       description = "SnapRAID data disks.";
       type = attrsOf str;
     };
-    parityFiles = mkOption {
+    parityFiles = lib.mkOption {
       default = [ ];
       example = [
         "/mnt/diskp/snapraid.parity"
@@ -35,7 +32,7 @@ in
       description = "SnapRAID parity files.";
       type = listOf str;
     };
-    contentFiles = mkOption {
+    contentFiles = lib.mkOption {
       default = [ ];
       example = [
         "/var/snapraid.content"
@@ -45,40 +42,40 @@ in
       description = "SnapRAID content list files.";
       type = listOf str;
     };
-    exclude = mkOption {
+    exclude = lib.mkOption {
       default = [ ];
       example = [ "*.unrecoverable" "/tmp/" "/lost+found/" ];
       description = "SnapRAID exclude directives.";
       type = listOf str;
     };
-    touchBeforeSync = mkOption {
+    touchBeforeSync = lib.mkOption {
       default = true;
       example = false;
       description =
         "Whether {command}`snapraid touch` should be run before {command}`snapraid sync`.";
       type = bool;
     };
-    sync.interval = mkOption {
+    sync.interval = lib.mkOption {
       default = "01:00";
       example = "daily";
       description = "How often to run {command}`snapraid sync`.";
       type = str;
     };
     scrub = {
-      interval = mkOption {
+      interval = lib.mkOption {
         default = "Mon *-*-* 02:00:00";
         example = "weekly";
         description = "How often to run {command}`snapraid scrub`.";
         type = str;
       };
-      plan = mkOption {
+      plan = lib.mkOption {
         default = 8;
         example = 5;
         description =
           "Percent of the array that should be checked by {command}`snapraid scrub`.";
         type = int;
       };
-      olderThan = mkOption {
+      olderThan = lib.mkOption {
         default = 10;
         example = 20;
         description =
@@ -86,7 +83,7 @@ in
         type = int;
       };
     };
-    extraConfig = mkOption {
+    extraConfig = lib.mkOption {
       default = "";
       example = ''
         nohidden
@@ -105,7 +102,7 @@ in
       nParity = builtins.length cfg.parityFiles;
       mkPrepend = pre: s: pre + s;
     in
-    mkIf cfg.enable {
+    lib.mkIf cfg.enable {
       assertions = [
         {
           assertion = nParity <= 6;
@@ -128,9 +125,9 @@ in
               prependContent = mkPrepend "content ";
               prependExclude = mkPrepend "exclude ";
             in
-            concatStringsSep "\n"
+            lib.concatStringsSep "\n"
               (map prependData
-                ((mapAttrsToList (name: value: name + " " + value)) dataDisks)
+                ((lib.mapAttrsToList (name: value: name + " " + value)) dataDisks)
               ++ zipListsWith (a: b: a + b)
                 ([ "parity " ] ++ map (i: toString i + "-parity ") (range 2 6))
                 parityFiles ++ map prependContent contentFiles
@@ -179,8 +176,8 @@ in
               let
                 contentDirs = map dirOf contentFiles;
               in
-              unique (
-                attrValues dataDisks ++ contentDirs
+              lib.unique (
+                lib.attrValues dataDisks ++ contentDirs
               );
           };
           unitConfig.After = "snapraid-sync.service";
@@ -227,10 +224,10 @@ in
                 # https://www.snapraid.it/manual#7.1
                 splitParityFiles = map (s: splitString "," s) parityFiles;
               in
-              unique (
-                attrValues dataDisks ++ splitParityFiles ++ contentDirs
+              lib.unique (
+                lib.attrValues dataDisks ++ splitParityFiles ++ contentDirs
               );
-          } // optionalAttrs touchBeforeSync {
+          } // lib.optionalAttrs touchBeforeSync {
             ExecStartPre = "${pkgs.snapraid}/bin/snapraid touch";
           };
         };
