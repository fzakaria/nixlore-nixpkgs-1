From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/47] nixos/services.lemmy: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:44 +0000
Message-ID: <369234.patch.a15a1f9b88e5@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/a15a1f9b88e5d8d83054f7d6282c28566d977171
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lemmy.nix | 83 +++++++++++------------
 1 file changed, 41 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index 02ba3acf06ca..458aa9b5ee49 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -5,17 +5,16 @@
   utils,
   ...
 }:
-with lib;
 let
   cfg = config.services.lemmy;
   settingsFormat = pkgs.formats.json { };
 in
 {
-  meta.maintainers = with maintainers; [ happysalada ];
+  meta.maintainers = with lib.maintainers; [ happysalada ];
   meta.doc = ./lemmy.md;
 
   imports = [
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "services"
       "lemmy"
       "jwtSecretPath"
@@ -24,86 +23,86 @@ in
 
   options.services.lemmy = {
 
-    enable = mkEnableOption "lemmy a federated alternative to reddit in rust";
+    enable = lib.mkEnableOption "lemmy a federated alternative to reddit in rust";
 
     server = {
-      package = mkPackageOption pkgs "lemmy-server" { };
+      package = lib.mkPackageOption pkgs "lemmy-server" { };
     };
 
     ui = {
-      package = mkPackageOption pkgs "lemmy-ui" { };
+      package = lib.mkPackageOption pkgs "lemmy-ui" { };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 1234;
         description = "Port where lemmy-ui should listen for incoming requests.";
       };
     };
 
-    caddy.enable = mkEnableOption "exposing lemmy with the caddy reverse proxy";
-    nginx.enable = mkEnableOption "exposing lemmy with the nginx reverse proxy";
+    caddy.enable = lib.mkEnableOption "exposing lemmy with the caddy reverse proxy";
+    nginx.enable = lib.mkEnableOption "exposing lemmy with the nginx reverse proxy";
 
     database = {
-      createLocally = mkEnableOption "creation of database on the instance";
+      createLocally = lib.mkEnableOption "creation of database on the instance";
 
-      uri = mkOption {
-        type = with types; nullOr str;
+      uri = lib.mkOption {
+        type = with lib.types; nullOr str;
         default = null;
         description = "The connection URI to use. Takes priority over the configuration file if set.";
       };
 
-      uriFile = mkOption {
-        type = with types; nullOr path;
+      uriFile = lib.mkOption {
+        type = with lib.types; nullOr path;
         default = null;
         description = "File which contains the database uri.";
       };
     };
 
-    pictrsApiKeyFile = mkOption {
-      type = with types; nullOr path;
+    pictrsApiKeyFile = lib.mkOption {
+      type = with lib.types; nullOr path;
       default = null;
       description = "File which contains the value of `pictrs.api_key`.";
     };
 
-    smtpPasswordFile = mkOption {
-      type = with types; nullOr path;
+    smtpPasswordFile = lib.mkOption {
+      type = with lib.types; nullOr path;
       default = null;
       description = "File which contains the value of `email.smtp_password`.";
     };
 
-    adminPasswordFile = mkOption {
-      type = with types; nullOr path;
+    adminPasswordFile = lib.mkOption {
+      type = with lib.types; nullOr path;
       default = null;
       description = "File which contains the value of `setup.admin_password`.";
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       default = { };
       description = "Lemmy configuration";
 
-      type = types.submodule {
+      type = lib.types.submodule {
         freeformType = settingsFormat.type;
 
-        options.hostname = mkOption {
-          type = types.str;
+        options.hostname = lib.mkOption {
+          type = lib.types.str;
           default = null;
           description = "The domain name of your instance (eg 'lemmy.ml').";
         };
 
-        options.port = mkOption {
-          type = types.port;
+        options.port = lib.mkOption {
+          type = lib.types.port;
           default = 8536;
           description = "Port where lemmy should listen for incoming requests.";
         };
 
         options.captcha = {
-          enabled = mkOption {
-            type = types.bool;
+          enabled = lib.mkOption {
+            type = lib.types.bool;
             default = true;
             description = "Enable Captcha.";
           };
-          difficulty = mkOption {
-            type = types.enum [
+          difficulty = lib.mkOption {
+            type = lib.types.enum [
               "easy"
               "medium"
               "hard"
@@ -154,7 +153,7 @@ in
       services.lemmy.settings =
         lib.attrsets.recursiveUpdate
           (
-            mapAttrs (name: mkDefault) {
+            lib.mapAttrs (name: lib.mkDefault) {
               bind = "127.0.0.1";
               tls_enabled = true;
               pictrs = {
@@ -172,7 +171,7 @@ in
               rate_limit.image_per_second = 3600;
             }
             // {
-              database = mapAttrs (name: mkDefault) {
+              database = lib.mapAttrs (name: lib.mkDefault) {
                 user = "lemmy";
                 host = "/run/postgresql";
                 port = 5432;
@@ -189,7 +188,7 @@ in
           );
       # the option name is the id of the credential loaded by LoadCredential
 
-      services.postgresql = mkIf cfg.database.createLocally {
+      services.postgresql = lib.mkIf cfg.database.createLocally {
         enable = true;
         ensureDatabases = [ cfg.settings.database.database ];
         ensureUsers = [
@@ -202,8 +201,8 @@ in
 
       services.pict-rs.enable = true;
 
-      services.caddy = mkIf cfg.caddy.enable {
-        enable = mkDefault true;
+      services.caddy = lib.mkIf cfg.caddy.enable {
+        enable = lib.mkDefault true;
         virtualHosts."${cfg.settings.hostname}" = {
           extraConfig = ''
             handle_path /static/* {
@@ -240,8 +239,8 @@ in
         };
       };
 
-      services.nginx = mkIf cfg.nginx.enable {
-        enable = mkDefault true;
+      services.nginx = lib.mkIf cfg.nginx.enable {
+        enable = lib.mkDefault true;
         virtualHosts."${cfg.settings.hostname}".locations =
           let
             ui = "http://127.0.0.1:${toString cfg.ui.port}";
@@ -291,8 +290,8 @@ in
         }
         {
           assertion =
-            (!(hasAttrByPath [ "federation" ] cfg.settings))
-            && (!(hasAttrByPath [ "federation" "enabled" ] cfg.settings));
+            (!(lib.hasAttrByPath [ "federation" ] cfg.settings))
+            && (!(lib.hasAttrByPath [ "federation" "enabled" ] cfg.settings));
           message = "`services.lemmy.settings.federation` was removed in 0.17.0 and no longer has any effect";
         }
         {
@@ -315,7 +314,7 @@ in
               if cfg.database.uri != null then
                 cfg.database.uri
               else
-                (mkIf (cfg.database.createLocally) "postgres:///lemmy?host=/run/postgresql&user=lemmy");
+                (lib.mkIf (cfg.database.createLocally) "postgres:///lemmy?host=/run/postgresql&user=lemmy");
           };
 
           documentation = [
@@ -331,7 +330,7 @@ in
 
           # substitute secrets and prevent others from reading the result
           # if somehow $CREDENTIALS_DIRECTORY is not set we fail
-          preStart = mkIf (secrets != { }) ''
+          preStart = lib.mkIf (secrets != { }) ''
             set -u
             umask u=rw,g=,o=
             cd "$CREDENTIALS_DIRECTORY"
