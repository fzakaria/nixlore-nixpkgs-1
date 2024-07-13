From: "juli06" <juliankuhn06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gotify-server: add database options
Date: Sat, 13 Jul 2024 21:08:04 +0000
Message-ID: <326923.patch.ccf600e03013@nixpkgs.nixlore.dev>
In-Reply-To: <326923@nixpkgs.nixlore.dev>
References: <326923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326923/commits/ccf600e030138be0d4fc6a00faec9b23b2c24a86
X-GitHub-Login: juli0604
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/gotify-server.nix       | 75 ++++++++++++++++++-
 1 file changed, 73 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/gotify-server.nix b/nixos/modules/services/web-apps/gotify-server.nix
index b700fd14ee52..4cf018b931b7 100644
--- a/nixos/modules/services/web-apps/gotify-server.nix
+++ b/nixos/modules/services/web-apps/gotify-server.nix
@@ -1,8 +1,7 @@
 { pkgs, lib, config, ... }:
 
-with lib;
-
 let
+  inherit (lib) mkEnableOption mkOption mkIf types;
   cfg = config.services.gotify;
 in {
   options = {
@@ -24,6 +23,72 @@ in {
           gotify stores its runtime data.
         '';
       };
+
+      database = {
+        type = mkOption {
+          type = types.enum [ "sqlite3" "mysql" "postgres" ];
+          default = "sqlite3";
+          description = ''
+            The type of database gotify should connect to.
+          '';
+        };
+
+        path = mkOption {
+          type = types.str;
+          default = "data/gotify.db";
+          description = ''
+            The path of the sqlite3 database.
+          '';
+        };
+
+        host = mkOption {
+          type = types.str;
+          default = "localhost";
+          description = ''
+            The hostname of the database to connect to.
+          '';
+        };
+
+        port = mkOption {
+          type = types.nullOr types.port;
+          default = null;
+          description = ''
+            The port of the database to connect to.
+          '';
+        };
+
+        user = mkOption {
+          type = types.str;
+          default = "gotify";
+          description = ''
+            The username of the database to connect to.
+          '';
+        };
+
+        name = mkOption {
+          type = types.str;
+          default = "gotifydb";
+          description = ''
+            The name of the database to connect to.
+          '';
+        };
+
+        useSSL = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Whether the database connection should be secured by SSL / TLS.
+          '';
+        };
+
+        passwordFile = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = ''
+            The path to a file containing the database password.
+          '';
+        };
+      };
     };
   };
 
@@ -35,6 +100,11 @@ in {
 
       environment = {
         GOTIFY_SERVER_PORT = toString cfg.port;
+        GOTIFY_DATABASE_DIALECT = cfg.database.type;
+        GOTIFY_DATABASE_CONNECTION =
+          if cfg.database.type == "sqlite3" then cfg.database.path
+          else if cfg.database.type == "mysql" then "${cfg.database.user}:$DB_PASSWORD@tcp(${cfg.database.host}:${toString cfg.database.port})/${cfg.database.name}?charset=utf8&parseTime=True&loc=Local"
+          else ''sslmode=${if cfg.database.useSSL then "enable" else "disable"} host=${cfg.database.host} port=${toString cfg.database.port} user=${cfg.database.user} dbname=${cfg.database.name} password="$DB_PASSWORD"'';
       };
 
       serviceConfig = {
@@ -43,6 +113,7 @@ in {
         Restart = "always";
         DynamicUser = "yes";
         ExecStart = "${pkgs.gotify-server}/bin/server";
+        EnvironmentFile = [ cfg.database.passwordFile ];
       };
     };
   };
