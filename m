From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/48] nixos/services.spacecookie: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:01 +0000
Message-ID: <361257.patch.0305c27838e8@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/0305c27838e8b8f1b539c531f15420f005040a48
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/spacecookie.nix       | 53 +++++++++----------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
index 0e37b6d0305e..622db8f990f7 100644
--- a/nixos/modules/services/networking/spacecookie.nix
+++ b/nixos/modules/services/networking/spacecookie.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.spacecookie;
 
@@ -17,38 +14,38 @@ let
 
 in {
   imports = [
-    (mkRenamedOptionModule [ "services" "spacecookie" "root" ] [ "services" "spacecookie" "settings" "root" ])
-    (mkRenamedOptionModule [ "services" "spacecookie" "hostname" ] [ "services" "spacecookie" "settings" "hostname" ])
+    (lib.mkRenamedOptionModule [ "services" "spacecookie" "root" ] [ "services" "spacecookie" "settings" "root" ])
+    (lib.mkRenamedOptionModule [ "services" "spacecookie" "hostname" ] [ "services" "spacecookie" "settings" "hostname" ])
   ];
 
   options = {
 
     services.spacecookie = {
 
-      enable = mkEnableOption "spacecookie";
+      enable = lib.mkEnableOption "spacecookie";
 
-      package = mkPackageOption pkgs "spacecookie" {
+      package = lib.mkPackageOption pkgs "spacecookie" {
         example = "haskellPackages.spacecookie";
       };
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to open the necessary port in the firewall for spacecookie.
         '';
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 70;
         description = ''
           Port the gopher service should be exposed on.
         '';
       };
 
-      address = mkOption {
-        type = types.str;
+      address = lib.mkOption {
+        type = lib.types.str;
         default = "[::]";
         description = ''
           Address to listen on. Must be in the
@@ -57,12 +54,12 @@ in {
         '';
       };
 
-      settings = mkOption {
-        type = types.submodule {
+      settings = lib.mkOption {
+        type = lib.types.submodule {
           freeformType = format.type;
 
-          options.hostname = mkOption {
-            type = types.str;
+          options.hostname = lib.mkOption {
+            type = lib.types.str;
             default = "localhost";
             description = ''
               The hostname the service is reachable via. Clients
@@ -71,8 +68,8 @@ in {
             '';
           };
 
-          options.root = mkOption {
-            type = types.path;
+          options.root = lib.mkOption {
+            type = lib.types.path;
             default = "/srv/gopher";
             description = ''
               The directory spacecookie should serve via gopher.
@@ -83,11 +80,11 @@ in {
           };
 
           options.log = {
-            enable = mkEnableOption "logging for spacecookie"
+            enable = lib.mkEnableOption "logging for spacecookie"
               // { default = true; example = false; };
 
-            hide-ips = mkOption {
-              type = types.bool;
+            hide-ips = lib.mkOption {
+              type = lib.types.bool;
               default = true;
               description = ''
                 If enabled, spacecookie will hide personal
@@ -96,8 +93,8 @@ in {
               '';
             };
 
-            hide-time = mkOption {
-              type = types.bool;
+            hide-time = lib.mkOption {
+              type = lib.types.bool;
               # since we are starting with systemd anyways
               # we deviate from the default behavior here:
               # journald will add timestamps, so no need
@@ -109,8 +106,8 @@ in {
               '';
             };
 
-            level = mkOption {
-              type = types.enum [
+            level = lib.mkOption {
+              type = lib.types.enum [
                 "info"
                 "warn"
                 "error"
@@ -134,7 +131,7 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = !(cfg.settings ? user);
@@ -202,7 +199,7 @@ in {
       };
     };
 
-    networking.firewall = mkIf cfg.openFirewall {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
     };
   };
