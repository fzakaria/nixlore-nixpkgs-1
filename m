From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] nixos/xdg.mime: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:38 +0000
Message-ID: <335603.patch.62782850ea60@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/62782850ea60d8b97f066d28660e8e5288f4992e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/mime.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
index 2cd88be5b023..9bd1af397002 100644
--- a/nixos/modules/config/xdg/mime.nix
+++ b/nixos/modules/config/xdg/mime.nix
@@ -1,22 +1,19 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.xdg.mime;
-  associationOptions = with types; attrsOf (
-    coercedTo (either (listOf str) str) (x: concatStringsSep ";" (toList x)) str
+  associationOptions = with lib.types; attrsOf (
+    coercedTo (either (listOf str) str) (x: lib.concatStringsSep ";" (lib.toList x)) str
   );
 in
 
 {
   meta = {
-    maintainers = teams.freedesktop.members ++ (with maintainers; [ figsoda ]);
+    maintainers = lib.teams.freedesktop.members ++ (with lib.maintainers; [ figsoda ]);
   };
 
   options = {
-    xdg.mime.enable = mkOption {
-      type = types.bool;
+    xdg.mime.enable = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether to install files to support the
@@ -25,7 +22,7 @@ in
       '';
     };
 
-    xdg.mime.addedAssociations = mkOption {
+    xdg.mime.addedAssociations = lib.mkOption {
       type = associationOptions;
       default = {};
       example = {
@@ -39,7 +36,7 @@ in
       '';
     };
 
-    xdg.mime.defaultApplications = mkOption {
+    xdg.mime.defaultApplications = lib.mkOption {
       type = associationOptions;
       default = {};
       example = {
@@ -53,7 +50,7 @@ in
       '';
     };
 
-    xdg.mime.removedAssociations = mkOption {
+    xdg.mime.removedAssociations = lib.mkOption {
       type = associationOptions;
       default = {};
       example = {
@@ -68,13 +65,13 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    environment.etc."xdg/mimeapps.list" = mkIf (
+  config = lib.mkIf cfg.enable {
+    environment.etc."xdg/mimeapps.list" = lib.mkIf (
       cfg.addedAssociations != {}
       || cfg.defaultApplications != {}
       || cfg.removedAssociations != {}
     ) {
-      text = generators.toINI { } {
+      text = lib.generators.toINI { } {
         "Added Associations" = cfg.addedAssociations;
         "Default Applications" = cfg.defaultApplications;
         "Removed Associations" = cfg.removedAssociations;
