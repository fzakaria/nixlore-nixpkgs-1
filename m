From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/56] nixos/services.xandikos: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:55 +0000
Message-ID: <337780.patch.c955b4879d8e@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/c955b4879d8ee9590b55ae363c51cc1b6747a4f6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/xandikos.nix  | 41 +++++++++----------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
index 1b72cd03ba9c..cf0ed5c9fb9f 100644
--- a/nixos/modules/services/networking/xandikos.nix
+++ b/nixos/modules/services/networking/xandikos.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.xandikos;
 in
@@ -14,12 +11,12 @@ in
 
   options = {
     services.xandikos = {
-      enable = mkEnableOption "Xandikos CalDAV and CardDAV server";
+      enable = lib.mkEnableOption "Xandikos CalDAV and CardDAV server";
 
-      package = mkPackageOption pkgs "xandikos" { };
+      package = lib.mkPackageOption pkgs "xandikos" { };
 
-      address = mkOption {
-        type = types.str;
+      address = lib.mkOption {
+        type = lib.types.str;
         default = "localhost";
         description = ''
           The IP address on which Xandikos will listen.
@@ -27,14 +24,14 @@ in
         '';
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 8080;
         description = "The port of the Xandikos web application";
       };
 
-      routePrefix = mkOption {
-        type = types.str;
+      routePrefix = lib.mkOption {
+        type = lib.types.str;
         default = "/";
         description = ''
           Path to Xandikos.
@@ -42,10 +39,10 @@ in
         '';
       };
 
-      extraOptions = mkOption {
+      extraOptions = lib.mkOption {
         default = [ ];
-        type = types.listOf types.str;
-        example = literalExpression ''
+        type = lib.types.listOf lib.types.str;
+        example = lib.literalExpression ''
           [ "--autocreate"
             "--defaults"
             "--current-user-principal user"
@@ -57,24 +54,24 @@ in
         '';
       };
 
-      nginx = mkOption {
+      nginx = lib.mkOption {
         default = { };
         description = ''
           Configuration for nginx reverse proxy.
         '';
 
-        type = types.submodule {
+        type = lib.types.submodule {
           options = {
-            enable = mkOption {
-              type = types.bool;
+            enable = lib.mkOption {
+              type = lib.types.bool;
               default = false;
               description = ''
                 Configure the nginx reverse proxy settings.
               '';
             };
 
-            hostName = mkOption {
-              type = types.str;
+            hostName = lib.mkOption {
+              type = lib.types.str;
               description = ''
                 The hostname use to setup the virtualhost configuration
               '';
@@ -87,7 +84,7 @@ in
 
   };
 
-  config = mkIf cfg.enable (mkMerge [
+  config = lib.mkIf cfg.enable (lib.mkMerge [
     {
       meta.maintainers = with lib.maintainers; [ _0x4A6F ];
 
@@ -130,7 +127,7 @@ in
       };
     }
 
-    (mkIf cfg.nginx.enable {
+    (lib.mkIf cfg.nginx.enable {
       services.nginx = {
         enable = true;
         virtualHosts."${cfg.nginx.hostName}" = {
