From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] replace some replace-secret usages
Date: Fri, 19 Jul 2024 16:06:43 +0000
Message-ID: <328472.patch.ecc9dd9e55e2@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/ecc9dd9e55e28155ed935cd6fd7fb3862345b2ef
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/keycloak.nix | 17 ++---
 nixos/modules/services/web-apps/monica.nix   | 59 ++++++---------
 nixos/modules/services/web-apps/snipe-it.nix | 78 ++++++--------------
 nixos/tests/web-apps/snipe-it.nix            |  2 +-
 4 files changed, 54 insertions(+), 102 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 5d429675bafc..81c866ba332c 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -1,4 +1,4 @@
-{ config, options, pkgs, lib, ... }:
+{ config, options, pkgs, lib, utils, ... }:
 
 let
   cfg = config.services.keycloak;
@@ -616,10 +616,6 @@ in
               ]
               else [ ];
             secretPaths = catAttrs "_secret" (collect isSecret cfg.settings);
-            mkSecretReplacement = file: ''
-              replace-secret ${hashString "sha256" file} $CREDENTIALS_DIRECTORY/${baseNameOf file} /run/keycloak/conf/keycloak.conf
-            '';
-            secretReplacements = lib.concatMapStrings mkSecretReplacement secretPaths;
           in
           {
             after = databaseServices;
@@ -659,10 +655,13 @@ in
               ln -s ${themesBundle} /run/keycloak/themes
               ln -s ${keycloakBuild}/providers /run/keycloak/
 
-              install -D -m 0600 ${confFile} /run/keycloak/conf/keycloak.conf
-
-              ${secretReplacements}
-
+              ''
+              + utils.genConfigOutOfBand {
+                config = filteredConfig;
+                configLocation = "/run/keycloak/conf/keycloak.conf";
+                generator = utils.genConfigOutOfBandGeneratorAdapter keycloakConfig;
+              }
+              + ''
               # Escape any backslashes in the db parameters, since
               # they're otherwise unexpectedly read as escape
               # sequences.
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 6774e2c9bb46..77193a48fe23 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 with lib; let
@@ -221,26 +222,15 @@ in {
       type = with types;
         attrsOf
         (nullOr
-          (either
-            (oneOf [
-              bool
-              int
-              port
-              path
-              str
-            ])
-            (submodule {
-              options = {
-                _secret = mkOption {
-                  type = nullOr str;
-                  description = ''
-                    The path to a file containing the value the
-                    option should be set to in the final
-                    configuration file.
-                  '';
-                };
-              };
-            })));
+          (oneOf [
+            bool
+            int
+            port
+            path
+            str
+            outOfBand
+          ])
+        );
       default = {};
       example = ''
         {
@@ -289,6 +279,7 @@ in {
     services.monica.config = {
       APP_ENV = "production";
       APP_KEY._secret = cfg.appKeyFile;
+      APP_KEY.prefix = "base64:";
       APP_URL = cfg.appURL;
       DB_HOST = db.host;
       DB_PORT = db.port;
@@ -301,14 +292,16 @@ in {
       MAIL_PORT = mail.port;
       MAIL_USERNAME = mail.user;
       MAIL_ENCRYPTION = mail.encryption;
-      DB_PASSWORD._secret = db.passwordFile;
-      MAIL_PASSWORD._secret = mail.passwordFile;
       APP_SERVICES_CACHE = "/run/monica/cache/services.php";
       APP_PACKAGES_CACHE = "/run/monica/cache/packages.php";
       APP_CONFIG_CACHE = "/run/monica/cache/config.php";
       APP_ROUTES_CACHE = "/run/monica/cache/routes-v7.php";
       APP_EVENTS_CACHE = "/run/monica/cache/events.php";
       SESSION_SECURE_COOKIE = tlsEnabled;
+    } // optionalAttrs (db.passwordFile != null) {
+      DB_PASSWORD._secret = db.passwordFile;
+    } // optionalAttrs (mail.passwordFile != null) {
+      MAIL_PASSWORD._secret = mail.passwordFile;
     };
 
     environment.systemPackages = [artisan];
@@ -382,7 +375,6 @@ in {
       };
       path = [pkgs.replace-secret];
       script = let
-        isSecret = v: isAttrs v && v ? _secret && isString v._secret;
         monicaEnvVars = lib.generators.toKeyValue {
           mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
             mkValueString = v:
@@ -395,28 +387,21 @@ in {
                 then "true"
                 else if false == v
                 then "false"
-                else if isSecret v
-                then hashString "sha256" v._secret
                 else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
           };
         };
-        secretPaths = lib.mapAttrsToList (_: v: v._secret) (lib.filterAttrs (_: isSecret) cfg.config);
-        mkSecretReplacement = file: ''
-          replace-secret ${escapeShellArgs [(builtins.hashString "sha256" file) file "${cfg.dataDir}/.env"]}
-        '';
-        secretReplacements = lib.concatMapStrings mkSecretReplacement secretPaths;
         filteredConfig = lib.converge (lib.filterAttrsRecursive (_: v: ! elem v [{} null])) cfg.config;
-        monicaEnv = pkgs.writeText "monica.env" (monicaEnvVars filteredConfig);
       in ''
         # error handling
         set -euo pipefail
 
-        # create .env file
-        install -T -m 0600 -o ${user} ${monicaEnv} "${cfg.dataDir}/.env"
-        ${secretReplacements}
-        if ! grep 'APP_KEY=base64:' "${cfg.dataDir}/.env" >/dev/null; then
-          sed -i 's/APP_KEY=/APP_KEY=base64:/' "${cfg.dataDir}/.env"
-        fi
+         ''
+         + utils.genConfigOutOfBand {
+           config = filteredConfig;
+           configLocation = "${cfg.dataDir}/.env";
+           generator = utils.genConfigOutOfBandGeneratorAdapter monicaEnvVars;
+         }
+         + ''
 
         # migrate & seed db
         ${pkgs.php}/bin/php artisan key:generate --force
diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
index 272dd23d7271..585a919cc3eb 100644
--- a/nixos/modules/services/web-apps/snipe-it.nix
+++ b/nixos/modules/services/web-apps/snipe-it.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 
@@ -241,26 +241,15 @@ in {
       type = with types;
         attrsOf
           (nullOr
-            (either
-              (oneOf [
-                bool
-                int
-                port
-                path
-                str
-              ])
-              (submodule {
-                options = {
-                  _secret = mkOption {
-                    type = nullOr (oneOf [ str path ]);
-                    description = ''
-                      The path to a file containing the value the
-                      option should be set to in the final
-                      configuration file.
-                    '';
-                  };
-                };
-              })));
+            (oneOf [
+              bool
+              int
+              port
+              path
+              str
+              outOfBand
+            ])
+          );
       default = {};
       example = literalExpression ''
         {
@@ -309,12 +298,12 @@ in {
     services.snipe-it.config = {
       APP_ENV = "production";
       APP_KEY._secret = cfg.appKeyFile;
+      APP_KEY.prefixIfNotPresent = "base64:";
       APP_URL = cfg.appURL;
       DB_HOST = db.host;
       DB_PORT = db.port;
       DB_DATABASE = db.name;
       DB_USERNAME = db.user;
-      DB_PASSWORD._secret = db.passwordFile;
       MAIL_DRIVER = mail.driver;
       MAIL_FROM_NAME = mail.from.name;
       MAIL_FROM_ADDR = mail.from.address;
@@ -325,13 +314,16 @@ in {
       MAIL_PORT = mail.port;
       MAIL_USERNAME = mail.user;
       MAIL_ENCRYPTION = mail.encryption;
-      MAIL_PASSWORD._secret = mail.passwordFile;
       APP_SERVICES_CACHE = "/run/snipe-it/cache/services.php";
       APP_PACKAGES_CACHE = "/run/snipe-it/cache/packages.php";
       APP_CONFIG_CACHE = "/run/snipe-it/cache/config.php";
       APP_ROUTES_CACHE = "/run/snipe-it/cache/routes-v7.php";
       APP_EVENTS_CACHE = "/run/snipe-it/cache/events.php";
       SESSION_SECURE_COOKIE = tlsEnabled;
+    } // optionalAttrs (db.passwordFile != null) {
+      DB_PASSWORD._secret = db.passwordFile;
+    } // optionalAttrs (mail.passwordFile != null) {
+      MAIL_PASSWORD._secret = mail.passwordFile;
     };
 
     services.mysql = mkIf db.createLocally {
@@ -401,7 +393,6 @@ in {
       path = [ pkgs.replace-secret artisan ];
       script =
         let
-          isSecret  = v: isAttrs v && v ? _secret && (isString v._secret || builtins.isPath v._secret);
           snipeITEnvVars = lib.generators.toKeyValue {
             mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
               mkValueString = v: with builtins;
@@ -409,47 +400,24 @@ in {
                 else if isString     v then "\"${v}\""
                 else if true  ==     v then "true"
                 else if false ==     v then "false"
-                else if isSecret     v then
-                  if (isString v._secret) then
-                    hashString "sha256" v._secret
-                  else
-                    hashString "sha256" (builtins.readFile v._secret)
                 else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
             };
           };
-          secretPaths = lib.mapAttrsToList (_: v: v._secret) (lib.filterAttrs (_: isSecret) cfg.config);
-          mkSecretReplacement = file: ''
-            replace-secret ${escapeShellArgs [
-              (
-                if (isString file) then
-                  builtins.hashString "sha256" file
-                else
-                  builtins.hashString "sha256" (builtins.readFile file)
-              )
-              file
-              "${cfg.dataDir}/.env"
-            ]}
-          '';
-          secretReplacements = lib.concatMapStrings mkSecretReplacement secretPaths;
           filteredConfig = lib.converge (lib.filterAttrsRecursive (_: v: ! elem v [ {} null ])) cfg.config;
-          snipeITEnv = pkgs.writeText "snipeIT.env" (snipeITEnvVars filteredConfig);
         in ''
           # error handling
           set -euo pipefail
 
           # set permissions
           umask 077
-
-          # create .env file
-          install -T -m 0600 -o ${user} ${snipeITEnv} "${cfg.dataDir}/.env"
-
-          # replace secrets
-          ${secretReplacements}
-
-          # prepend `base64:` if it does not exist in APP_KEY
-          if ! grep 'APP_KEY=base64:' "${cfg.dataDir}/.env" >/dev/null; then
-              sed -i 's/APP_KEY=/APP_KEY=base64:/' "${cfg.dataDir}/.env"
-          fi
+          ''
+          + utils.genConfigOutOfBand {
+            config = filteredConfig;
+            configLocation = "${cfg.dataDir}/.env";
+            # generator = utils.genConfigOutOfBandGeneratorAdapter (x: generators.toINIWithGlobalSection {} { globalSection = x; });
+            generator = utils.genConfigOutOfBandGeneratorAdapter snipeITEnvVars;
+          }
+          + ''
 
           # purge cache
           rm "${cfg.dataDir}"/bootstrap/cache/*.php || true
diff --git a/nixos/tests/web-apps/snipe-it.nix b/nixos/tests/web-apps/snipe-it.nix
index 123d7742056b..310c461a989b 100644
--- a/nixos/tests/web-apps/snipe-it.nix
+++ b/nixos/tests/web-apps/snipe-it.nix
@@ -31,7 +31,7 @@ in {
           from.address = "snipe-it@localhost";
           replyTo.address = "snipe-it@localhost";
           user = "snipe-it@localhost";
-          passwordFile = toString (pkgs.writeText "snipe-it-mail-pass" "a-secure-mail-password");
+          passwordFile = pkgs.writeText "snipe-it-mail-pass" "a-secure-mail-password";
         };
       };
     };
