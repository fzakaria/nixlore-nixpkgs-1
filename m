From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/53] nixos/services.mobilizon: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:12 +0000
Message-ID: <337799.patch.23a12b9474db@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/23a12b9474db35cc14b90c6adc4860b15df0c78b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mobilizon.nix | 63 +++++++++----------
 1 file changed, 30 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
index d70c50d981de..13502d7570e2 100644
--- a/nixos/modules/services/web-apps/mobilizon.nix
+++ b/nixos/modules/services/web-apps/mobilizon.nix
@@ -4,9 +4,6 @@
   config,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.mobilizon;
 
@@ -64,7 +61,7 @@ in
 {
   options = {
     services.mobilizon = {
-      enable = mkEnableOption "Mobilizon federated organization and mobilization platform";
+      enable = lib.mkEnableOption "Mobilizon federated organization and mobilization platform";
 
       nginx.enable = lib.mkOption {
         type = lib.types.bool;
@@ -75,21 +72,21 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "mobilizon" { };
+      package = lib.mkPackageOption pkgs "mobilizon" { };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type =
           let
             elixirTypes = settingsFormat.lib.types;
           in
-          types.submodule {
+          lib.types.submodule {
             freeformType = settingsFormat.type;
 
             options = {
               ":mobilizon" = {
 
                 "Mobilizon.Web.Endpoint" = {
-                  url.host = mkOption {
+                  url.host = lib.mkOption {
                     type = elixirTypes.str;
                     defaultText = lib.literalMD ''
                       ''${settings.":mobilizon".":instance".hostname}
@@ -100,14 +97,14 @@ in
                   };
 
                   http = {
-                    port = mkOption {
+                    port = lib.mkOption {
                       type = elixirTypes.port;
                       default = 4000;
                       description = ''
                         The port to run the server
                       '';
                     };
-                    ip = mkOption {
+                    ip = lib.mkOption {
                       type = elixirTypes.tuple;
                       default = settingsFormat.lib.mkTuple [
                         0
@@ -125,7 +122,7 @@ in
                     };
                   };
 
-                  has_reverse_proxy = mkOption {
+                  has_reverse_proxy = lib.mkOption {
                     type = elixirTypes.bool;
                     default = true;
                     description = ''
@@ -135,23 +132,23 @@ in
                 };
 
                 ":instance" = {
-                  name = mkOption {
+                  name = lib.mkOption {
                     type = elixirTypes.str;
                     description = ''
                       The fallback instance name if not configured into the admin UI
                     '';
                   };
 
-                  hostname = mkOption {
+                  hostname = lib.mkOption {
                     type = elixirTypes.str;
                     description = ''
                       Your instance's hostname
                     '';
                   };
 
-                  email_from = mkOption {
+                  email_from = lib.mkOption {
                     type = elixirTypes.str;
-                    defaultText = literalExpression ''
+                    defaultText = lib.literalExpression ''
                       noreply@''${settings.":mobilizon".":instance".hostname}
                     '';
                     description = ''
@@ -159,9 +156,9 @@ in
                     '';
                   };
 
-                  email_reply_to = mkOption {
+                  email_reply_to = lib.mkOption {
                     type = elixirTypes.str;
-                    defaultText = literalExpression ''
+                    defaultText = lib.literalExpression ''
                       ''${email_from}
                     '';
                     description = ''
@@ -171,8 +168,8 @@ in
                 };
 
                 "Mobilizon.Storage.Repo" = {
-                  socket_dir = mkOption {
-                    type = types.nullOr elixirTypes.str;
+                  socket_dir = lib.mkOption {
+                    type = lib.types.nullOr elixirTypes.str;
                     default = postgresqlSocketDir;
                     description = ''
                       Path to the postgres socket directory.
@@ -188,16 +185,16 @@ in
                     '';
                   };
 
-                  username = mkOption {
-                    type = types.nullOr elixirTypes.str;
+                  username = lib.mkOption {
+                    type = lib.types.nullOr elixirTypes.str;
                     default = user;
                     description = ''
                       User used to connect to the database
                     '';
                   };
 
-                  database = mkOption {
-                    type = types.nullOr elixirTypes.str;
+                  database = lib.mkOption {
+                    type = lib.types.nullOr elixirTypes.str;
                     default = "mobilizon_prod";
                     description = ''
                       Name of the database
@@ -218,7 +215,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions = [
       {
@@ -244,7 +241,7 @@ in
       ":mobilizon" = {
         "Mobilizon.Web.Endpoint" = {
           server = true;
-          url.host = mkDefault instanceSettings.hostname;
+          url.host = lib.mkDefault instanceSettings.hostname;
           secret_key_base = settingsFormat.lib.mkGetEnv { envVariable = "MOBILIZON_INSTANCE_SECRET"; };
         };
 
@@ -253,16 +250,16 @@ in
         };
 
         ":instance" = {
-          registrations_open = mkDefault false;
-          demo = mkDefault false;
-          email_from = mkDefault "noreply@${instanceSettings.hostname}";
-          email_reply_to = mkDefault instanceSettings.email_from;
+          registrations_open = lib.mkDefault false;
+          demo = lib.mkDefault false;
+          email_from = lib.mkDefault "noreply@${instanceSettings.hostname}";
+          email_reply_to = lib.mkDefault instanceSettings.email_from;
         };
 
         "Mobilizon.Storage.Repo" = {
           # Forced by upstream since it uses PostgreSQL-specific extensions
           adapter = settingsFormat.lib.mkAtom "Ecto.Adapters.Postgres";
-          pool_size = mkDefault 10;
+          pool_size = lib.mkDefault 10;
         };
       };
 
@@ -305,7 +302,7 @@ in
         ProtectSystem = "full";
         NoNewPrivileges = true;
 
-        ReadWritePaths = mkIf isLocalPostgres postgresqlSocketDir;
+        ReadWritePaths = lib.mkIf isLocalPostgres postgresqlSocketDir;
       };
     };
 
@@ -360,7 +357,7 @@ in
 
     # Add the required PostgreSQL extensions to the local PostgreSQL server,
     # if local PostgreSQL is configured.
-    systemd.services.mobilizon-postgresql = mkIf isLocalPostgres {
+    systemd.services.mobilizon-postgresql = lib.mkIf isLocalPostgres {
       description = "Mobilizon PostgreSQL setup";
 
       after = [ "postgresql.service" ];
@@ -398,7 +395,7 @@ in
       "Z /var/lib/mobilizon 700 mobilizon mobilizon - -"
     ];
 
-    services.postgresql = mkIf isLocalPostgres {
+    services.postgresql = lib.mkIf isLocalPostgres {
       enable = true;
       ensureDatabases = [ repoSettings.database ];
       ensureUsers = [
