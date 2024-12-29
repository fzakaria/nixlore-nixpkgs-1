From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/47] nixos/services.bookstack: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:21 +0000
Message-ID: <369234.patch.2d27a1e47be6@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/2d27a1e47be6553bb304be481abde6b0e6fc2bd0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bookstack.nix | 139 +++++++++---------
 1 file changed, 68 insertions(+), 71 deletions(-)

diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index 696f486cd90a..4a88a35f0d0c 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.bookstack;
   bookstack = cfg.package.override {
@@ -28,35 +25,35 @@ let
 
 in {
   imports = [
-    (mkRemovedOptionModule [ "services" "bookstack" "extraConfig" ] "Use services.bookstack.config instead.")
-    (mkRemovedOptionModule [ "services" "bookstack" "cacheDir" ] "The cache directory is now handled automatically.")
+    (lib.mkRemovedOptionModule [ "services" "bookstack" "extraConfig" ] "Use services.bookstack.config instead.")
+    (lib.mkRemovedOptionModule [ "services" "bookstack" "cacheDir" ] "The cache directory is now handled automatically.")
   ];
 
   options.services.bookstack = {
-    enable = mkEnableOption "BookStack";
+    enable = lib.mkEnableOption "BookStack";
 
-    package = mkPackageOption pkgs "bookstack" { };
+    package = lib.mkPackageOption pkgs "bookstack" { };
 
-    user = mkOption {
+    user = lib.mkOption {
       default = "bookstack";
       description = "User bookstack runs as.";
-      type = types.str;
+      type = lib.types.str;
     };
 
-    group = mkOption {
+    group = lib.mkOption {
       default = "bookstack";
       description = "Group bookstack runs as.";
-      type = types.str;
+      type = lib.types.str;
     };
 
-    appKeyFile = mkOption {
+    appKeyFile = lib.mkOption {
       description = ''
         A file containing the Laravel APP_KEY - a 32 character long,
         base64 encoded key used for encryption where needed. Can be
         generated with `head -c 32 /dev/urandom | base64`.
       '';
       example = "/run/keys/bookstack-appkey";
-      type = types.path;
+      type = lib.types.path;
     };
 
     hostname = lib.mkOption {
@@ -69,7 +66,7 @@ in {
       '';
     };
 
-    appURL = mkOption {
+    appURL = lib.mkOption {
       description = ''
         The root URL that you want to host BookStack on. All URLs in BookStack will be generated using this value.
         If you change this in the future you may need to run a command to update stored URLs in the database. Command example: `php artisan bookstack:update-url https://old.example.com https://new.example.com`
@@ -77,39 +74,39 @@ in {
       default = "http${lib.optionalString tlsEnabled "s"}://${cfg.hostname}";
       defaultText = ''http''${lib.optionalString tlsEnabled "s"}://''${cfg.hostname}'';
       example = "https://example.com";
-      type = types.str;
+      type = lib.types.str;
     };
 
-    dataDir = mkOption {
+    dataDir = lib.mkOption {
       description = "BookStack data directory";
       default = "/var/lib/bookstack";
-      type = types.path;
+      type = lib.types.path;
     };
 
     database = {
-      host = mkOption {
-        type = types.str;
+      host = lib.mkOption {
+        type = lib.types.str;
         default = "localhost";
         description = "Database host address.";
       };
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 3306;
         description = "Database host port.";
       };
-      name = mkOption {
-        type = types.str;
+      name = lib.mkOption {
+        type = lib.types.str;
         default = "bookstack";
         description = "Database name.";
       };
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = user;
-        defaultText = literalExpression "user";
+        defaultText = lib.literalExpression "user";
         description = "Database username.";
       };
-      passwordFile = mkOption {
-        type = with types; nullOr path;
+      passwordFile = lib.mkOption {
+        type = with lib.types; nullOr path;
         default = null;
         example = "/run/keys/bookstack-dbpassword";
         description = ''
@@ -117,47 +114,47 @@ in {
           {option}`database.user`.
         '';
       };
-      createLocally = mkOption {
-        type = types.bool;
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Create the database and database user locally.";
       };
     };
 
     mail = {
-      driver = mkOption {
-        type = types.enum [ "smtp" "sendmail" ];
+      driver = lib.mkOption {
+        type = lib.types.enum [ "smtp" "sendmail" ];
         default = "smtp";
         description = "Mail driver to use.";
       };
-      host = mkOption {
-        type = types.str;
+      host = lib.mkOption {
+        type = lib.types.str;
         default = "localhost";
         description = "Mail host address.";
       };
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 1025;
         description = "Mail host port.";
       };
-      fromName = mkOption {
-        type = types.str;
+      fromName = lib.mkOption {
+        type = lib.types.str;
         default = "BookStack";
         description = "Mail \"from\" name.";
       };
-      from = mkOption {
-        type = types.str;
+      from = lib.mkOption {
+        type = lib.types.str;
         default = "mail@bookstackapp.com";
         description = "Mail \"from\" email.";
       };
-      user = mkOption {
-        type = with types; nullOr str;
+      user = lib.mkOption {
+        type = with lib.types; nullOr str;
         default = null;
         example = "bookstack";
         description = "Mail username.";
       };
-      passwordFile = mkOption {
-        type = with types; nullOr path;
+      passwordFile = lib.mkOption {
+        type = with lib.types; nullOr path;
         default = null;
         example = "/run/keys/bookstack-mailpassword";
         description = ''
@@ -165,22 +162,22 @@ in {
           {option}`mail.user`.
         '';
       };
-      encryption = mkOption {
-        type = with types; nullOr (enum [ "tls" ]);
+      encryption = lib.mkOption {
+        type = with lib.types; nullOr (enum [ "tls" ]);
         default = null;
         description = "SMTP encryption mechanism to use.";
       };
     };
 
-    maxUploadSize = mkOption {
-      type = types.str;
+    maxUploadSize = lib.mkOption {
+      type = lib.types.str;
       default = "18M";
       example = "1G";
       description = "The maximum size for uploads (e.g. images).";
     };
 
-    poolConfig = mkOption {
-      type = with types; attrsOf (oneOf [ str int bool ]);
+    poolConfig = lib.mkOption {
+      type = with lib.types; attrsOf (oneOf [ str int bool ]);
       default = {
         "pm" = "dynamic";
         "pm.max_children" = 32;
@@ -195,13 +192,13 @@ in {
       '';
     };
 
-    nginx = mkOption {
-      type = types.submodule (
-        recursiveUpdate
+    nginx = lib.mkOption {
+      type = lib.types.submodule (
+        lib.recursiveUpdate
           (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {}
       );
       default = {};
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           serverAliases = [
             "bookstack.''${config.networking.domain}"
@@ -216,8 +213,8 @@ in {
       '';
     };
 
-    config = mkOption {
-      type = with types;
+    config = lib.mkOption {
+      type = with lib.types;
         attrsOf
           (nullOr
             (either
@@ -230,7 +227,7 @@ in {
               ])
               (submodule {
                 options = {
-                  _secret = mkOption {
+                  _secret = lib.mkOption {
                     type = nullOr str;
                     description = ''
                       The path to a file containing the value the
@@ -241,7 +238,7 @@ in {
                 };
               })));
       default = {};
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           ALLOWED_IFRAME_HOSTS = "https://example.com";
           WKHTMLTOPDF = "/home/user/bins/wkhtmltopdf";
@@ -274,7 +271,7 @@ in {
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions = [
       { assertion = db.createLocally -> db.user == user;
@@ -311,9 +308,9 @@ in {
 
     environment.systemPackages = [ artisan ];
 
-    services.mysql = mkIf db.createLocally {
+    services.mysql = lib.mkIf db.createLocally {
       enable = true;
-      package = mkDefault pkgs.mariadb;
+      package = lib.mkDefault pkgs.mariadb;
       ensureDatabases = [ db.name ];
       ensureUsers = [
         { name = db.user;
@@ -338,12 +335,12 @@ in {
     };
 
     services.nginx = {
-      enable = mkDefault true;
+      enable = lib.mkDefault true;
       recommendedTlsSettings = true;
       recommendedOptimisation = true;
       recommendedGzipSettings = true;
-      virtualHosts.${cfg.hostname} = mkMerge [ cfg.nginx {
-        root = mkForce "${bookstack}/public";
+      virtualHosts.${cfg.hostname} = lib.mkMerge [ cfg.nginx {
+        root = lib.mkForce "${bookstack}/public";
         locations = {
           "/" = {
             index = "index.php";
@@ -362,7 +359,7 @@ in {
     systemd.services.bookstack-setup = {
       description = "Preparation tasks for BookStack";
       before = [ "phpfpm-bookstack.service" ];
-      after = optional db.createLocally "mysql.service";
+      after = lib.optional db.createLocally "mysql.service";
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         Type = "oneshot";
@@ -375,7 +372,7 @@ in {
       path = [ pkgs.replace-secret ];
       script =
         let
-          isSecret = v: isAttrs v && v ? _secret && isString v._secret;
+          isSecret = v: lib.isAttrs v && v ? _secret && lib.isString v._secret;
           bookstackEnvVars = lib.generators.toKeyValue {
             mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
               mkValueString = v: with builtins;
@@ -389,10 +386,10 @@ in {
           };
           secretPaths = lib.mapAttrsToList (_: v: v._secret) (lib.filterAttrs (_: isSecret) cfg.config);
           mkSecretReplacement = file: ''
-            replace-secret ${escapeShellArgs [ (builtins.hashString "sha256" file) file "${cfg.dataDir}/.env" ]}
+            replace-secret ${lib.escapeShellArgs [ (builtins.hashString "sha256" file) file "${cfg.dataDir}/.env" ]}
           '';
           secretReplacements = lib.concatMapStrings mkSecretReplacement secretPaths;
-          filteredConfig = lib.converge (lib.filterAttrsRecursive (_: v: ! elem v [ {} null ])) cfg.config;
+          filteredConfig = lib.converge (lib.filterAttrsRecursive (_: v: ! lib.elem v [ {} null ])) cfg.config;
           bookstackEnv = pkgs.writeText "bookstack.env" (bookstackEnvVars filteredConfig);
         in ''
         # error handling
@@ -434,19 +431,19 @@ in {
     };
 
     users = {
-      users = mkIf (user == "bookstack") {
+      users = lib.mkIf (user == "bookstack") {
         bookstack = {
           inherit group;
           isSystemUser = true;
         };
         "${config.services.nginx.user}".extraGroups = [ group ];
       };
-      groups = mkIf (group == "bookstack") {
+      groups = lib.mkIf (group == "bookstack") {
         bookstack = {};
       };
     };
 
   };
 
-  meta.maintainers = with maintainers; [ ymarkus ];
+  meta.maintainers = with lib.maintainers; [ ymarkus ];
 }
