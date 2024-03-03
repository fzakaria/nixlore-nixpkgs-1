From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hedgedoc: use the new runtime-substitution JSON format
Date: Sun, 03 Mar 2024 15:13:10 +0000
Message-ID: <293034.patch.6ebacf82d254@nixpkgs.nixlore.dev>
In-Reply-To: <293034@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034/commits/6ebacf82d254d961a09dc777f4ae750abde5dc39
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Maximilian Bosch <maximilian@mbosch.me>
---
 nixos/modules/services/web-apps/hedgedoc.nix | 51 +++++++-------------
 nixos/tests/hedgedoc.nix                     | 22 +++------
 2 files changed, 25 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index adcfe80a7332..f60b93cafbe0 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -14,7 +14,7 @@ let
   else
     "codimd";
 
-  settingsFormat = pkgs.formats.json { };
+  settingsFormat = pkgs.formats.jsonWithRuntimeSubstitution { };
 in
 {
   meta.maintainers = with lib.maintainers; [ SuperSandro2000 h7x4 ];
@@ -30,6 +30,20 @@ in
       please move these files to `/var/lib/hedgedoc/uploads`, or set the option to point
       at the correct location.
     '')
+    (lib.mkRemovedOptionModule [ "services" "hedgedoc" "environmentFile" ] ''
+      This option and the module's envsubst behaviour have been
+      removed in favour of a more robust secret injection mechanism.
+
+      You can now use systemd credentials or define settings to be loaded from files at runtime as follows:
+      ```
+      systemd.services.hedgedoc.serviceConfig.LoadCredential = "oauth-client-secret:/run/secrets/hedgedoc-oauth-client-secret";
+      services.hedgedoc.settings.oauth2.clientSecret = lib.stringFromSystemdCredential "oauth-client-secret";
+      services.hedgedoc.settings.db.password = lib.stringFromRuntimeFile "/run/secrets/hedgedoc-db-password";
+      ```
+
+      Note that if using files, the permissions of the file must allow
+      the hedgedoc user to read it.
+    '')
   ];
 
   options.services.hedgedoc = {
@@ -197,34 +211,6 @@ in
         for documentation.
       '';
     };
-
-    environmentFile = mkOption {
-      type = with types; nullOr path;
-      default = null;
-      example = "/var/lib/hedgedoc/hedgedoc.env";
-      description = mdDoc ''
-        Environment file as defined in {manpage}`systemd.exec(5)`.
-
-        Secrets may be passed to the service without adding them to the world-readable
-        Nix store, by specifying placeholder variables as the option value in Nix and
-        setting these variables accordingly in the environment file.
-
-        ```
-          # snippet of HedgeDoc-related config
-          services.hedgedoc.settings.dbURL = "postgres://hedgedoc:\''${DB_PASSWORD}@db-host:5432/hedgedocdb";
-          services.hedgedoc.settings.minio.secretKey = "$MINIO_SECRET_KEY";
-        ```
-
-        ```
-          # content of the environment file
-          DB_PASSWORD=verysecretdbpassword
-          MINIO_SECRET_KEY=verysecretminiokey
-        ```
-
-        Note that this file needs to be available on the host on which
-        `HedgeDoc` is running.
-      '';
-    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -248,14 +234,12 @@ in
       after = [ "networking.target" ];
       preStart =
         let
-          configFile = settingsFormat.generate "hedgedoc-config.json" {
+          configGenerator = settingsFormat.generate "hedgedoc-config.json" {
             production = cfg.settings;
           };
         in
         ''
-          ${pkgs.envsubst}/bin/envsubst \
-            -o /run/${name}/config.json \
-            -i ${configFile}
+          ${configGenerator} > /run/${name}/config.json
           ${pkgs.coreutils}/bin/mkdir -p ${cfg.settings.uploadsPath}
         '';
       serviceConfig = {
@@ -270,7 +254,6 @@ in
         ReadWritePaths = [
           "-${cfg.settings.uploadsPath}"
         ] ++ lib.optionals (cfg.settings.db ? "storage") [ "-${cfg.settings.db.storage}" ];
-        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
         Environment = [
           "CMD_CONFIG_FILE=/run/${name}/config.json"
           "NODE_ENV=production"
diff --git a/nixos/tests/hedgedoc.nix b/nixos/tests/hedgedoc.nix
index 16e0dc14e947..75d60a98a253 100644
--- a/nixos/tests/hedgedoc.nix
+++ b/nixos/tests/hedgedoc.nix
@@ -13,25 +13,18 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
 
     hedgedocPostgresWithTCPSocket = { ... }: {
       systemd.services.hedgedoc.after = [ "postgresql.service" ];
+      systemd.services.hedgedoc.serviceConfig.SetCredential = "dbpassword:snakeoilpassword";
       services = {
         hedgedoc = {
           enable = true;
           settings.db = {
             dialect = "postgres";
             user = "hedgedoc";
-            password = "$DB_PASSWORD";
+            password = lib.stringFromSystemdCredential "dbpassword";
             host = "localhost";
             port = 5432;
             database = "hedgedocdb";
           };
-
-          /*
-           * Do not use pkgs.writeText for secrets as
-           * they will end up in the world-readable Nix store.
-           */
-          environmentFile = pkgs.writeText "hedgedoc-env" ''
-            DB_PASSWORD=snakeoilpassword
-          '';
         };
         postgresql = {
           enable = true;
@@ -45,20 +38,21 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
 
     hedgedocPostgresWithUNIXSocket = { ... }: {
       systemd.services.hedgedoc.after = [ "postgresql.service" ];
+      # In a non-test scenario, this should be emplaced by some
+      # secrets handling mechanism like sops-nix or colmena secrets.
+      systemd.tmpfiles.rules = [
+        "L+ /run/secrets/hedgedoc-db-password - - - - ${pkgs.writeText "password" "snakeoilpassword"}"
+      ];
       services = {
         hedgedoc = {
           enable = true;
           settings.db = {
             dialect = "postgres";
             user = "hedgedoc";
-            password = "$DB_PASSWORD";
+            password = lib.stringFromRuntimeFile "/run/secrets/hedgedoc-db-password";
             host = "/run/postgresql";
             database = "hedgedocdb";
           };
-
-          environmentFile = pkgs.writeText "hedgedoc-env" ''
-            DB_PASSWORD=snakeoilpassword
-          '';
         };
         postgresql = {
           enable = true;
