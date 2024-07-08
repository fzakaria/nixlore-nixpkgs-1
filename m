From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limesurvey: switch to nginx
Date: Mon, 08 Jul 2024 22:45:36 +0000
Message-ID: <325665.patch.d4cb3a6b5e42@nixpkgs.nixlore.dev>
In-Reply-To: <325665@nixpkgs.nixlore.dev>
References: <325665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325665/commits/d4cb3a6b5e421d357e5903b135fd94cbc3d029cb
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/limesurvey.nix  | 103 +++++++++---------
 nixos/tests/limesurvey.nix                    |   3 +-
 2 files changed, 52 insertions(+), 54 deletions(-)

diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index dbcd9eae2d29..cc33ae0a998a 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -3,13 +3,13 @@
 let
 
   inherit (lib) mkDefault mkEnableOption mkForce mkIf mkMerge mkOption mkPackageOption;
-  inherit (lib) literalExpression mapAttrs optional optionalString types;
+  inherit (lib) literalExpression mapAttrs optional optionalString types recursiveUpdate;
 
   cfg = config.services.limesurvey;
   fpm = config.services.phpfpm.pools.limesurvey;
 
   user = "limesurvey";
-  group = config.services.httpd.group;
+  group = config.services.nginx.group;
   stateDir = "/var/lib/limesurvey";
 
   configType = with types; oneOf [ (attrsOf configType) str int bool ] // {
@@ -18,7 +18,7 @@ let
 
   limesurveyConfig = pkgs.writeText "config.php" ''
     <?php
-      return \array_merge(
+      return \array_merge_recursive(
         \json_decode('${builtins.toJSON cfg.config}', true),
         [
           'config' => [
@@ -154,18 +154,21 @@ in
     };
 
     virtualHost = mkOption {
-      type = types.submodule (import ../web-servers/apache-httpd/vhost-options.nix);
+      type = types.submodule (
+        recursiveUpdate
+          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
+          { }
+      );
       example = literalExpression ''
         {
-          hostName = "survey.example.org";
-          adminAddr = "webmaster@example.org";
+          serverName = "survey.example.org";
           forceSSL = true;
           enableACME = true;
         }
       '';
       description = ''
-        Apache configuration can be done by adapting `services.httpd.virtualHosts.<name>`.
-        See [](#opt-services.httpd.virtualHosts) for further information.
+        Nginx configuration can be done by adapting `services.nginx.virtualHosts.<name>`.
+        See [](#opt-services.nginx.virtualHosts) for further information.
       '';
     };
 
@@ -187,7 +190,7 @@ in
 
     config = mkOption {
       type = configType;
-      default = {};
+      default = { };
       description = ''
         LimeSurvey configuration. Refer to
         <https://manual.limesurvey.org/Optional_settings>
@@ -201,19 +204,24 @@ in
   config = mkIf cfg.enable {
 
     assertions = [
-      { assertion = cfg.database.createLocally -> cfg.database.type == "mysql";
+      {
+        assertion = cfg.database.createLocally -> cfg.database.type == "mysql";
         message = "services.limesurvey.createLocally is currently only supported for database type 'mysql'";
       }
-      { assertion = cfg.database.createLocally -> cfg.database.user == user;
+      {
+        assertion = cfg.database.createLocally -> cfg.database.user == user;
         message = "services.limesurvey.database.user must be set to ${user} if services.limesurvey.database.createLocally is set true";
       }
-      { assertion = cfg.database.createLocally -> cfg.database.socket != null;
+      {
+        assertion = cfg.database.createLocally -> cfg.database.socket != null;
         message = "services.limesurvey.database.socket must be set if services.limesurvey.database.createLocally is set to true";
       }
-      { assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
+      {
+        assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
         message = "a password cannot be specified if services.limesurvey.database.createLocally is set to true";
       }
-      { assertion = cfg.encryptionKey != null || cfg.encryptionKeyFile != null;
+      {
+        assertion = cfg.encryptionKey != null || cfg.encryptionKeyFile != null;
         message = ''
           You must set `services.limesurvey.encryptionKeyFile` to a file containing a 32-character uppercase hex string.
 
@@ -221,7 +229,8 @@ in
           in the LimeSurvey interface and create backups before filling the key.
         '';
       }
-      { assertion = cfg.encryptionNonce != null || cfg.encryptionNonceFile != null;
+      {
+        assertion = cfg.encryptionNonce != null || cfg.encryptionNonceFile != null;
         message = ''
           You must set `services.limesurvey.encryptionNonceFile` to a file containing a 24-character uppercase hex string.
 
@@ -250,6 +259,7 @@ in
       config = {
         tempdir = "${stateDir}/tmp";
         uploaddir = "${stateDir}/upload";
+        userquestionthemerootdir = "${stateDir}/upload/themes/question";
         force_ssl = mkIf (cfg.virtualHost.addSSL || cfg.virtualHost.forceSSL || cfg.virtualHost.onlySSL) "on";
         config.defaultlang = "en";
       };
@@ -260,7 +270,8 @@ in
       package = mkDefault pkgs.mariadb;
       ensureDatabases = [ cfg.database.name ];
       ensureUsers = [
-        { name = cfg.database.user;
+        {
+          name = cfg.database.user;
           ensurePermissions = {
             "${cfg.database.name}.*" = "SELECT, CREATE, INSERT, UPDATE, DELETE, ALTER, DROP, INDEX";
           };
@@ -277,8 +288,8 @@ in
       # with the root user so we copy the credentials to a place accessible to Limesurvey
       phpEnv.CREDENTIALS_DIRECTORY = "${stateDir}/credentials";
       settings = {
-        "listen.owner" = config.services.httpd.user;
-        "listen.group" = config.services.httpd.group;
+        "listen.owner" = config.services.nginx.user;
+        "listen.group" = config.services.nginx.group;
       } // cfg.poolConfig;
     };
     systemd.services.phpfpm-limesurvey.serviceConfig = {
@@ -294,40 +305,28 @@ in
       ];
     };
 
-    services.httpd = {
+
+    services.nginx = {
       enable = true;
-      adminAddr = mkDefault cfg.virtualHost.adminAddr;
-      extraModules = [ "proxy_fcgi" ];
-      virtualHosts.${cfg.virtualHost.hostName} = mkMerge [ cfg.virtualHost {
-        documentRoot = mkForce "${cfg.package}/share/limesurvey";
-        extraConfig = ''
-          Alias "/tmp" "${stateDir}/tmp"
-          <Directory "${stateDir}">
-            AllowOverride all
-            Require all granted
-            Options -Indexes +FollowSymlinks
-          </Directory>
-
-          Alias "/upload" "${stateDir}/upload"
-          <Directory "${stateDir}/upload">
-            AllowOverride all
-            Require all granted
-            Options -Indexes
-          </Directory>
-
-          <Directory "${cfg.package}/share/limesurvey">
-            <FilesMatch "\.php$">
-              <If "-f %{REQUEST_FILENAME}">
-                SetHandler "proxy:unix:${fpm.socket}|fcgi://localhost/"
-              </If>
-            </FilesMatch>
-
-            AllowOverride all
-            Options -Indexes
-            DirectoryIndex index.php
-          </Directory>
-        '';
-      } ];
+      virtualHosts.${cfg.virtualHost.serverName} = lib.mkMerge [
+        cfg.virtualHost
+        {
+          root = lib.mkForce "${cfg.package}/share/limesurvey";
+          locations = {
+            "/" = {
+              index = "index.php";
+              tryFiles = "$uri /index.php?$args";
+            };
+
+            "~ \.php$".extraConfig = ''
+              fastcgi_pass unix:${config.services.phpfpm.pools."limesurvey".socket};
+            '';
+            "/tmp".root = "/var/lib/limesurvey";
+            "/upload/".root = "/var/lib/limesurvey";
+
+          };
+        }
+      ];
     };
 
     systemd.tmpfiles.rules = [
@@ -362,7 +361,7 @@ in
       };
     };
 
-    systemd.services.httpd.after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
+    systemd.services.nginx.after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
 
     users.users.${user} = {
       group = group;
diff --git a/nixos/tests/limesurvey.nix b/nixos/tests/limesurvey.nix
index 87e9fe1cdc14..f90be43a74c2 100644
--- a/nixos/tests/limesurvey.nix
+++ b/nixos/tests/limesurvey.nix
@@ -6,8 +6,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     services.limesurvey = {
       enable = true;
       virtualHost = {
-        hostName = "example.local";
-        adminAddr = "root@example.local";
+        serverName = "example.local";
       };
       encryptionKeyFile = pkgs.writeText "key" (lib.strings.replicate 32 "0");
       encryptionNonceFile = pkgs.writeText "nonce" (lib.strings.replicate 24 "0");
