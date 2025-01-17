From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rippleDataApi: drop
Date: Fri, 17 Jan 2025 15:05:09 +0000
Message-ID: <374568.patch.f0726244095f@nixpkgs.nixlore.dev>
In-Reply-To: <374568@nixpkgs.nixlore.dev>
References: <374568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374568/commits/f0726244095f3f0b1495561c37c59e7fc4f8819d
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package was removed already in #358864.

[0] https://github.com/NixOS/nixpkgs/pull/358864

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 doc/release-notes/rl-2505.section.md          |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 .../modules/services/misc/ripple-data-api.nix | 209 ------------------
 4 files changed, 5 insertions(+), 210 deletions(-)
 delete mode 100644 nixos/modules/services/misc/ripple-data-api.nix

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index 0f1c131fd2e9..4c0dd9a82574 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -6,6 +6,8 @@
 
 - `services.rippled` has been removed, as `rippled` was broken and had not been updated since 2022.
 
+- `services.rippleDataApi` has been removed, as `ripple-data-api` was broken and had not been updated since 2022.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ### Titanium removed {#sec-nixpkgs-release-25.05-incompatibilities-titanium-removed}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e4131984abb0..46ecc484966c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -860,7 +860,6 @@
   ./services/misc/redlib.nix
   ./services/misc/redmine.nix
   ./services/misc/renovate.nix
-  ./services/misc/ripple-data-api.nix
   ./services/misc/rmfakecloud.nix
   ./services/misc/rkvm.nix
   ./services/misc/rshim.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 2f9ed5ed3189..0276208e8a1c 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -298,6 +298,9 @@ in
     (mkRemovedOptionModule [ "services" "rippled" ] ''
       The corresponding package was broken, abandoned upstream and thus removed from nixpkgs.
     '')
+    (mkRemovedOptionModule [ "services" "rippleDataApi" ] ''
+      The corresponding package was broken, abandoned upstream and thus removed from nixpkgs.
+    '')
 
     # Do NOT add any option renames here, see top of the file
   ];
diff --git a/nixos/modules/services/misc/ripple-data-api.nix b/nixos/modules/services/misc/ripple-data-api.nix
deleted file mode 100644
index dd48cdeead07..000000000000
--- a/nixos/modules/services/misc/ripple-data-api.nix
+++ /dev/null
@@ -1,209 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.rippleDataApi;
-
-  deployment_env_config = builtins.toJSON {
-    production = {
-      port = toString cfg.port;
-      maxSockets = 150;
-      batchSize = 100;
-      startIndex = 32570;
-      rippleds = cfg.rippleds;
-      redis = {
-        enable = cfg.redis.enable;
-        host = cfg.redis.host;
-        port = cfg.redis.port;
-        options.auth_pass = null;
-      };
-    };
-  };
-
-  db_config = builtins.toJSON {
-    production = {
-      username = lib.optional (cfg.couchdb.pass != "") cfg.couchdb.user;
-      password = lib.optional (cfg.couchdb.pass != "") cfg.couchdb.pass;
-      host = cfg.couchdb.host;
-      port = cfg.couchdb.port;
-      database = cfg.couchdb.db;
-      protocol = "http";
-    };
-  };
-
-in
-{
-  options = {
-    services.rippleDataApi = {
-      enable = lib.mkEnableOption "ripple data api";
-
-      port = lib.mkOption {
-        description = "Ripple data api port";
-        default = 5993;
-        type = lib.types.port;
-      };
-
-      importMode = lib.mkOption {
-        description = "Ripple data api import mode.";
-        default = "liveOnly";
-        type = lib.types.enum [
-          "live"
-          "liveOnly"
-        ];
-      };
-
-      minLedger = lib.mkOption {
-        description = "Ripple data api minimal ledger to fetch.";
-        default = null;
-        type = lib.types.nullOr lib.types.int;
-      };
-
-      maxLedger = lib.mkOption {
-        description = "Ripple data api maximal ledger to fetch.";
-        default = null;
-        type = lib.types.nullOr lib.types.int;
-      };
-
-      redis = {
-        enable = lib.mkOption {
-          description = "Whether to enable caching of ripple data to redis.";
-          default = true;
-          type = lib.types.bool;
-        };
-
-        host = lib.mkOption {
-          description = "Ripple data api redis host.";
-          default = "localhost";
-          type = lib.types.str;
-        };
-
-        port = lib.mkOption {
-          description = "Ripple data api redis port.";
-          default = 5984;
-          type = lib.types.port;
-        };
-      };
-
-      couchdb = {
-        host = lib.mkOption {
-          description = "Ripple data api couchdb host.";
-          default = "localhost";
-          type = lib.types.str;
-        };
-
-        port = lib.mkOption {
-          description = "Ripple data api couchdb port.";
-          default = 5984;
-          type = lib.types.port;
-        };
-
-        db = lib.mkOption {
-          description = "Ripple data api couchdb database.";
-          default = "rippled";
-          type = lib.types.str;
-        };
-
-        user = lib.mkOption {
-          description = "Ripple data api couchdb username.";
-          default = "rippled";
-          type = lib.types.str;
-        };
-
-        pass = lib.mkOption {
-          description = "Ripple data api couchdb password.";
-          default = "";
-          type = lib.types.str;
-        };
-
-        create = lib.mkOption {
-          description = "Whether to create couchdb database needed by ripple data api.";
-          type = lib.types.bool;
-          default = true;
-        };
-      };
-
-      rippleds = lib.mkOption {
-        description = "List of rippleds to be used by ripple data api.";
-        default = [
-          "http://s_east.ripple.com:51234"
-          "http://s_west.ripple.com:51234"
-        ];
-        type = lib.types.listOf lib.types.str;
-      };
-    };
-  };
-
-  config = lib.mkIf (cfg.enable) {
-    services.couchdb.enable = lib.mkDefault true;
-    services.couchdb.bindAddress = lib.mkDefault "0.0.0.0";
-    services.redis.enable = lib.mkDefault true;
-
-    systemd.services.ripple-data-api = {
-      after = [
-        "couchdb.service"
-        "redis.service"
-        "ripple-data-api-importer.service"
-      ];
-      wantedBy = [ "multi-user.target" ];
-
-      environment = {
-        NODE_ENV = "production";
-        DEPLOYMENT_ENVS_CONFIG = pkgs.writeText "deployment.environment.json" deployment_env_config;
-        DB_CONFIG = pkgs.writeText "db.config.json" db_config;
-      };
-
-      serviceConfig = {
-        ExecStart = "${pkgs.ripple-data-api}/bin/api";
-        Restart = "always";
-        User = "ripple-data-api";
-      };
-    };
-
-    systemd.services.ripple-data-importer = {
-      after = [ "couchdb.service" ];
-      wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.curl ];
-
-      environment = {
-        NODE_ENV = "production";
-        DEPLOYMENT_ENVS_CONFIG = pkgs.writeText "deployment.environment.json" deployment_env_config;
-        DB_CONFIG = pkgs.writeText "db.config.json" db_config;
-        LOG_FILE = "/dev/null";
-      };
-
-      serviceConfig =
-        let
-          importMode =
-            if cfg.minLedger != null && cfg.maxLedger != null then
-              "${toString cfg.minLedger} ${toString cfg.maxLedger}"
-            else
-              cfg.importMode;
-        in
-        {
-          ExecStart = "${pkgs.ripple-data-api}/bin/importer ${importMode} debug";
-          Restart = "always";
-          User = "ripple-data-api";
-        };
-
-      preStart = lib.mkMerge [
-        (lib.mkIf (cfg.couchdb.create) ''
-          HOST="http://${
-            lib.optionalString (cfg.couchdb.pass != "") "${cfg.couchdb.user}:${cfg.couchdb.pass}@"
-          }${cfg.couchdb.host}:${toString cfg.couchdb.port}"
-          curl -X PUT $HOST/${cfg.couchdb.db} || true
-        '')
-        "${pkgs.ripple-data-api}/bin/update-views"
-      ];
-    };
-
-    users.users.ripple-data-api = {
-      description = "Ripple data api user";
-      isSystemUser = true;
-      group = "ripple-data-api";
-    };
-    users.groups.ripple-data-api = { };
-  };
-}
