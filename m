From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vencloud: init
Date: Wed, 15 Jan 2025 20:10:09 +0000
Message-ID: <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
In-Reply-To: <374132@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132/commits/6e0fd81fa7c9ee2e80aaf470a80644c5d87b99bf
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Seth Flynn <getchoo@tuta.io>
Co-authored-by: Marie Ramlow <me@nycode.dev>
---
 nixos/doc/manual/redirects.json               |   6 +
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-servers/vencloud.md  |   7 +
 .../modules/services/web-servers/vencloud.nix | 214 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-servers/vencloud.nix          |  28 +++
 7 files changed, 259 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/vencloud.md
 create mode 100644 nixos/modules/services/web-servers/vencloud.nix
 create mode 100644 nixos/tests/web-servers/vencloud.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index d35b554cbff8..76a23492ba19 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -188,6 +188,12 @@
   "module-services-dump1090-fa-configuration": [
     "index.html#module-services-dump1090-fa-configuration"
   ],
+  "module-services-vencloud": [
+    "index.html#module-services-vencloud"
+  ],
+  "module-services-vencloud-basic-usage": [
+    "index.html#module-services-vencloud-basic-usage"
+  ],
   "preface": [
     "index.html#preface"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 534bc7a9a09a..1a242c1402e3 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -40,6 +40,8 @@
 
 - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
 
+- [Vencloud](https://github.com/vencord/vencloud) is a cloud settings sync API for [Vencord](https://github.com/Vendicated/Vencord). Available as [services.vencloud](#module-services-vencloud)
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dc8c2560c94a..ee4965ed56ae 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1794,6 +1794,7 @@
   ./services/web-servers/unit/default.nix
   ./services/web-servers/uwsgi.nix
   ./services/web-servers/varnish/default.nix
+  ./services/web-servers/vencloud.nix
   ./services/x11/clight.nix
   ./services/x11/colord.nix
   ./services/x11/desktop-managers/default.nix
diff --git a/nixos/modules/services/web-servers/vencloud.md b/nixos/modules/services/web-servers/vencloud.md
new file mode 100644
index 000000000000..ae95e1b1fffe
--- /dev/null
+++ b/nixos/modules/services/web-servers/vencloud.md
@@ -0,0 +1,7 @@
+# Vencloud {#module-services-vencloud}
+
+[Vencloud](https://github.com/vencord/vencloud) is a cloud settings sync API for [Vencord](https://github.com/Vendicated/Vencord).
+
+## Basic Usage {#module-services-vencloud-basic-usage}
+
+Vencloud is exclusively configured through it's [settings](#opt-services.vencloud.settings), using environment variables as configuration. [Check out the .env file example for more settings](https://github.com/Vencord/Vencloud/blob/main/.env.example).
diff --git a/nixos/modules/services/web-servers/vencloud.nix b/nixos/modules/services/web-servers/vencloud.nix
new file mode 100644
index 000000000000..3d2b3f3debdf
--- /dev/null
+++ b/nixos/modules/services/web-servers/vencloud.nix
@@ -0,0 +1,214 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+  cfg = config.services.vencloud;
+  cfgRedis = config.services.vencloud.settings.redis;
+  settingsFormat = pkgs.formats.keyValue { };
+in
+{
+  meta.doc = ./vencloud.md;
+  meta.maintainers = with lib.maintainers; [ eveeifyeve ];
+
+  options.services.vencloud = {
+    enable = mkEnableOption "Selfhosted vencloud api";
+
+    package = mkPackageOption pkgs "vencloud" { };
+
+    # NOTE: All settings are required to be specified alwise it will error out.
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          DISCORD_CLIENT_ID = mkOption {
+            type = types.int;
+            example = 321436435432;
+            description = "The client ID that should be used for Discord OAuth.";
+          };
+
+          DISCORD_CLIENT_SECRET_FILE = mkOption {
+            type = types.str;
+            example = "/path/to/discord_secret_file";
+            description = "The client secret file that should be used for Discord OAuth.";
+          };
+
+          DISCORD_REDIRECT_URI = mkOption {
+            type = types.str;
+            default = "http://localhost:8000/v1/oauth/callback";
+            example = "https://example.com/v1/oauth/callback";
+            description = "The redirect URI that should be used for Discord OAuth.";
+          };
+
+          PEPPER_SETTINGS_FILE = mkOption {
+            type = types.str;
+            example = "/path/to/pepper_settings_file";
+            description = ''
+              Pepper settings file for hashing settings
+
+              To generate the pepper secret use `openssl rand -hex 64`.
+            '';
+          };
+
+          PEPPER_SECRET_FILE = mkOption {
+            type = types.str;
+            example = "/path/to/pepper_secret_file";
+            description = ''
+              The pepper secrets file for hashing secrets
+
+              To generate the pepper secret use `openssl rand -hex 64`.
+            '';
+          };
+
+          SIZE_LIMIT = mkOption {
+            type = types.nullOr types.int;
+            default = 32000000; # Default is: 32MB
+            description = "Amount of storage you want to backup.";
+          };
+
+          ALLOWED_USERS = mkOption {
+            type = with types; nullOr (listOf str);
+            default = null;
+            description = "The allowed users to use the instance.";
+          };
+
+          PROMETHEUS = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = true;
+            description = "Ability to exposes a /metric endpoint for prometheus.";
+          };
+
+          PROXY_HEADER = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = "X-Forwarded-For";
+            description = "Ability to set proxy header if using vencord in a proxy.";
+          };
+
+          ROOT_REDIRECT = mkOption {
+            type = types.str;
+            default = "https://github.com/Vencord/Vencloud";
+            description = "The repo where your local copy of vencloud is located.";
+          };
+
+          HOST = mkOption {
+            type = types.str;
+            default = "0.0.0.0";
+            description = "The host that Vencloud should listen on.";
+          };
+
+          PORT = mkOption {
+            type = types.port;
+            default = 8080;
+            description = "The port that Vencloud should listen on.";
+          };
+
+          redis = {
+            createLocally = mkOption {
+              type = types.bool;
+              default = true;
+              description = "Configure a local redis server for Vencloud.";
+            };
+
+            host = mkOption {
+              type = types.str;
+              default = "localhost";
+              description = "Redis host.";
+            };
+
+            port = mkOption {
+              type = types.port;
+              default = 6379;
+              description = "Redis port.";
+            };
+
+            user = mkOption {
+              type = with types; nullOr str;
+              default = null;
+              description = "Optional username used for authentication with redis.";
+            };
+
+            passwordFile = mkOption {
+              type = with types; nullOr path;
+              default = null;
+              example = "/run/keys/vencloud/pasword-redis-db";
+              description = "Path to a file containing the redis password.";
+            };
+
+            useSSL = mkOption {
+              type = types.bool;
+              default = true;
+              description = "Use SSL if using a redis network connection.";
+            };
+          };
+        };
+      };
+      default = { };
+
+      description = ''
+        Configuration for Vencloud, exported as environment variables.
+        See
+        <link xlink:href="https://github.com/Vencord/Vencloud/blob/main/.env.example"/>
+        for supported values.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.redis.servers.vencloud.enable = cfgRedis.createLocally;
+    systemd.services.vencloud = {
+      description = "Vencord's API for cloud settings sync";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        DynamicUser = true;
+        Restart = "on-failure";
+        Environment = {
+          ALLOWED_USERS = lib.concatStringsSep "," cfg.ALLOWED_USERS; # Comma seperated!
+        }
+        // lib.filterAttrs (
+          name: _:
+          name != "DISCORD_CLIENT_SECRET_FILE"
+          || "ALLOWED_USERS" # Comma seperated!
+          || "PEPPER_SETTINGS"
+          || "PEPPER_SETTINGS"
+          || "redis"
+        );
+        LoadCredential =
+          "DISCORD_CLIENT_SECRET:${cfg.settings.DISCORD_CLIENT_SECRET_FILE}"
+          ++ "PEPPER_SETTINGS:${cfg.settings.PEPPER_SETTINGS_FILE}"
+          ++ "PEPPER_SECRET:${cfg.settings.PEPPER_SECRET_FILE}"
+          ++ lib.optional (cfg.redis.passwordFile != null) "REDIS_PASSWORD:${cfg.redis.passwordFile}";
+      };
+
+      script =
+        let
+          redisUsername = lib.optionalString (cfgRedis.user != null) (cfg.redis.user);
+          redisHost = cfgRedis.host;
+          redisPort = toString.cfgRedis.port;
+          redisProtocol = if cfgRedis.useSSL then "rediss" else "redis";
+        in
+        ''
+          export DISCORD_CLIENT_SECRET="$(${pkgs.systemd}/bin/systemd-creds cat DISCORD_CLIENT_SECRET)"
+          export PEPPER_SETTINGS="$(${pkgs.systemd}/bin/systemd-creds cat PEPPER_SETTINGS)"
+          export PEPPER_SECRET="$(${pkgs.systemd}/bin/systemd-creds cat PEPPER_SECRET)"
+          export REDIS_URL="${redisProtocol}://${redisUsername}:$(${config.systemd.package}/bin/systemd-creds cat REDIS_PASSWORD)@${redisHost}:${redisPort}"
+          exec ${lib.getExe cfg.package}
+        '';
+    };
+  };
+
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3c0547d4578c..c2960868ea2b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1671,6 +1671,7 @@ in
   vdirsyncer = runTest ./vdirsyncer.nix;
   vector = import ./vector { inherit runTest; };
   velocity = runTest ./velocity.nix;
+  vencloud = runTest ./web-servers/vencloud.nix;
   vengi-tools = runTest ./vengi-tools.nix;
   victorialogs = import ./victorialogs { inherit runTest; };
   victoriametrics = import ./victoriametrics { inherit runTest; };
diff --git a/nixos/tests/web-servers/vencloud.nix b/nixos/tests/web-servers/vencloud.nix
new file mode 100644
index 000000000000..d8dc7cf4fe24
--- /dev/null
+++ b/nixos/tests/web-servers/vencloud.nix
@@ -0,0 +1,28 @@
+import ../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "vencloud";
+    meta.maintainers = with lib.maintainers; [ eveeifyeve ];
+
+    nodes.server = {
+      services.vencloud = {
+        enable = true;
+        settings = {
+          redis = {
+            enable = true;
+            user = "vencloud";
+            host = "localhost";
+            port = 6379;
+          };
+        };
+      };
+    };
+
+    testScript = ''
+      server.start()
+      server.wait_for_unit("vencloud.service")
+      server.wait_for_open_port(8080)
+      server.succeed("curl --fail http://localhost:8080/")
+    '';
+  }
+)
