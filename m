From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] nixos/searx: cleanup, sort config
Date: Sun, 06 Oct 2024 02:01:17 +0000
Message-ID: <346777.patch.7e7377e043e0@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/7e7377e043e06fb275cb89e0d77fce70b1394d5c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 269 ++++++++++----------
 1 file changed, 132 insertions(+), 137 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 591696f739e6..0b5ee7259d3b 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -15,8 +15,8 @@ let
 
   settingsFile = pkgs.writeText "settings.yml" (builtins.toJSON cfg.settings);
 
-  limiterSettingsFile = (pkgs.formats.toml { }).generate "limiter.toml" cfg.limiterSettings;
   faviconsSettingsFile = (pkgs.formats.toml { }).generate "favicons.toml" cfg.faviconsSettings;
+  limiterSettingsFile = (pkgs.formats.toml { }).generate "limiter.toml" cfg.limiterSettings;
 
   generateConfig = ''
     cd ${runDir}
@@ -46,11 +46,8 @@ let
     // {
       description = "JSON value";
     };
-
 in
-
 {
-
   imports = [
     (mkRenamedOptionModule [ "services" "searx" "configFile" ] [ "services" "searx" "settingsFile" ])
     (mkRenamedOptionModule [ "services" "searx" "runInUwsgi" ] [ "services" "searx" "configureUwsgi" ])
@@ -69,10 +66,8 @@ in
         type = types.nullOr types.path;
         default = null;
         description = ''
-          Environment file (see {manpage}`systemd.exec(5)`
-          "EnvironmentFile=" section for the syntax) to define variables for
-          Searx. This option can be used to safely include secret keys into the
-          Searx configuration.
+          Environment file (see {manpage}`systemd.exec(5)` "EnvironmentFile=" section for the syntax) to define variables for Searx.
+          This option can be used to safely include secret keys into the Searx configuration.
         '';
       };
 
@@ -80,8 +75,8 @@ in
         type = types.bool;
         default = false;
         description = ''
-          Configure a local Redis server for SearXNG. This is required if you
-          want to enable the rate limiter and bot protection of SearXNG.
+          Configure a local Redis server for SearXNG.
+          This is required if you want to enable the rate limiter and bot protection of SearXNG.
         '';
       };
 
@@ -89,28 +84,26 @@ in
         type = types.attrsOf settingType;
         default = { };
         example = literalExpression ''
-          { server.port = 8080;
+          {
+            server.port = 8080;
             server.bind_address = "0.0.0.0";
             server.secret_key = "@SEARX_SECRET_KEY@";
 
-            engines = lib.singleton
-              { name = "wolframalpha";
-                shortcut = "wa";
-                api_key = "@WOLFRAM_API_KEY@";
-                engine = "wolframalpha_api";
-              };
+            engines = lib.singleton {
+              name = "wolframalpha";
+              shortcut = "wa";
+              api_key = "@WOLFRAM_API_KEY@";
+              engine = "wolframalpha_api";
+            };
           }
         '';
         description = ''
-          Searx settings. These will be merged with (taking precedence over)
-          the default configuration. It's also possible to refer to
-          environment variables
-          (defined in [](#opt-services.searx.environmentFile))
-          using the syntax `@VARIABLE_NAME@`.
+          Searx settings.
+          These will be merged with (taking precedence over) the default configuration.
+          It's also possible to refer to environment variables (defined in [](#opt-services.searx.environmentFile)) using the syntax `@VARIABLE_NAME@`.
 
           ::: {.note}
-          For available settings, see the Searx
-          [docs](https://docs.searxng.org/admin/settings/index.html).
+          For available settings, see the Searx [docs](https://docs.searxng.org/admin/settings/index.html).
           :::
         '';
       };
@@ -119,39 +112,15 @@ in
         type = types.path;
         default = "${runDir}/settings.yml";
         description = ''
-          The path of the Searx server settings.yml file. If no file is
-          specified, a default file is used (default config file has debug mode
-          enabled). Note: setting this options overrides
-          [](#opt-services.searx.settings).
+          The path of the Searx server settings.yml file.
+          If no file is specified, a default file is used (default config file has debug mode enabled).
 
-          ::: {.warning}
-          This file, along with any secret key it contains, will be copied
-          into the world-readable Nix store.
+          ::: {.note}
+          Setting this options overrides [](#opt-services.searx.settings).
           :::
-        '';
-      };
-
-      limiterSettings = mkOption {
-        type = types.attrsOf settingType;
-        default = { };
-        example = literalExpression ''
-          {
-            real_ip = {
-              x_for = 1;
-              ipv4_prefix = 32;
-              ipv6_prefix = 56;
-            }
-            botdetection.ip_lists.block_ip = [
-              # "93.184.216.34" # example.org
-            ];
-          }
-        '';
-        description = ''
-          Limiter settings for SearXNG.
 
-          ::: {.note}
-          For available settings, see the SearXNG
-          [schema file](https://github.com/searxng/searxng/blob/master/searx/limiter.toml).
+          ::: {.warning}
+          This file, along with any secret key it contains, will be copied into the world-readable Nix store.
           :::
         '';
       };
@@ -184,6 +153,30 @@ in
         '';
       };
 
+      limiterSettings = mkOption {
+        type = types.attrsOf settingType;
+        default = { };
+        example = literalExpression ''
+          {
+            real_ip = {
+              x_for = 1;
+              ipv4_prefix = 32;
+              ipv6_prefix = 56;
+            }
+            botdetection.ip_lists.block_ip = [
+              # "93.184.216.34" # example.org
+            ];
+          }
+        '';
+        description = ''
+          Limiter settings for SearXNG.
+
+          ::: {.note}
+          For available settings, see the SearXNG [schema file](https://github.com/searxng/searxng/blob/master/searx/limiter.toml).
+          :::
+        '';
+      };
+
       package = mkPackageOption pkgs "searxng" { };
 
       configureUwsgi = mkOption {
@@ -219,105 +212,107 @@ in
           should listen.
         '';
       };
-
     };
-
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    users.users.searx = {
-      description = "Searx daemon user";
-      group = "searx";
-      isSystemUser = true;
-    };
-
-    users.groups.searx = { };
-
-    systemd.services.searx-init = {
-      description = "Initialise Searx settings";
-      serviceConfig =
-        {
-          Type = "oneshot";
-          RemainAfterExit = true;
-          User = "searx";
-          RuntimeDirectory = "searx";
-          RuntimeDirectoryMode = "750";
-        }
-        // optionalAttrs (cfg.environmentFile != null) {
-          EnvironmentFile = builtins.toPath cfg.environmentFile;
+    environment = {
+      etc = {
+        "searxng/favicons.toml" = lib.mkIf (cfg.faviconsSettings != { }) {
+          source = faviconsSettingsFile;
         };
-      script = generateConfig;
-    };
-
-    systemd.services.searx = mkIf (!cfg.configureUwsgi) {
-      description = "Searx server, the meta search engine.";
-      wantedBy = [ "multi-user.target" ];
-      requires = [ "searx-init.service" ];
-      after = [
-        "searx-init.service"
-        "network.target"
-      ];
-      serviceConfig =
-        {
-          User = "searx";
-          Group = "searx";
-          ExecStart = lib.getExe cfg.package;
-        }
-        // optionalAttrs (cfg.environmentFile != null) {
-          EnvironmentFile = builtins.toPath cfg.environmentFile;
+        "searxng/limiter.toml" = lib.mkIf (cfg.limiterSettings != { }) {
+          source = limiterSettingsFile;
         };
-      environment = {
-        SEARX_SETTINGS_PATH = cfg.settingsFile;
-        SEARXNG_SETTINGS_PATH = cfg.settingsFile;
       };
+      systemPackages = [ cfg.package ];
     };
 
-    systemd.services.uwsgi = mkIf cfg.configureUwsgi {
-      requires = [ "searx-init.service" ];
-      after = [ "searx-init.service" ];
-    };
+    services = {
+      redis.servers.searx = lib.mkIf cfg.redisCreateLocally {
+        enable = true;
+        user = "searx";
+        port = 0;
+      };
 
-    services.searx.settings = {
-      # merge NixOS settings with defaults settings.yml
-      use_default_settings = mkDefault true;
-      redis.url = lib.mkIf cfg.redisCreateLocally "unix://${config.services.redis.servers.searx.unixSocket}";
+      searx.settings = {
+        # merge NixOS settings with defaults settings.yml
+        use_default_settings = mkDefault true;
+        redis.url = lib.mkIf cfg.redisCreateLocally "unix://${config.services.redis.servers.searx.unixSocket}";
+      };
+
+      uwsgi = mkIf cfg.configureUwsgi {
+        enable = true;
+        plugins = [ "python3" ];
+        instance.type = "emperor";
+        instance.vassals.searx = {
+          type = "normal";
+          strict = true;
+          immediate-uid = "searx";
+          immediate-gid = "searx";
+          lazy-apps = true;
+          enable-threads = true;
+          module = "searx.webapp";
+          env = [
+            "SEARXNG_SETTINGS_PATH=${cfg.settingsFile}"
+          ];
+          buffer-size = 32768;
+          pythonPackages = self: [ cfg.package ];
+        } // cfg.uwsgiConfig;
+      };
     };
 
-    services.uwsgi = mkIf cfg.configureUwsgi {
-      enable = true;
-      plugins = [ "python3" ];
-
-      instance.type = "emperor";
-      instance.vassals.searx = {
-        type = "normal";
-        strict = true;
-        immediate-uid = "searx";
-        immediate-gid = "searx";
-        lazy-apps = true;
-        enable-threads = true;
-        module = "searx.webapp";
-        env = [
-          "SEARXNG_SETTINGS_PATH=${cfg.settingsFile}"
+    systemd.services = {
+      searx-init = {
+        description = "Initialise Searx settings";
+        serviceConfig =
+          {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            User = "searx";
+            RuntimeDirectory = "searx";
+            RuntimeDirectoryMode = "750";
+          }
+          // optionalAttrs (cfg.environmentFile != null) {
+            EnvironmentFile = builtins.toPath cfg.environmentFile;
+          };
+        script = generateConfig;
+      };
+
+      searx = mkIf (!cfg.configureUwsgi) {
+        description = "Searx server, the meta search engine.";
+        wantedBy = [ "multi-user.target" ];
+        requires = [ "searx-init.service" ];
+        after = [
+          "searx-init.service"
+          "network.target"
         ];
-        buffer-size = 32768;
-        pythonPackages = self: [ cfg.package ];
-      } // cfg.uwsgiConfig;
-    };
+        serviceConfig =
+          {
+            User = "searx";
+            Group = "searx";
+            ExecStart = lib.getExe cfg.package;
+          }
+          // optionalAttrs (cfg.environmentFile != null) {
+            EnvironmentFile = builtins.toPath cfg.environmentFile;
+          };
+        environment = {
+          SEARXNG_SETTINGS_PATH = cfg.settingsFile;
+        };
+      };
 
-    services.redis.servers.searx = lib.mkIf cfg.redisCreateLocally {
-      enable = true;
-      user = "searx";
-      port = 0;
+      uwsgi = mkIf cfg.configureUwsgi {
+        requires = [ "searx-init.service" ];
+        after = [ "searx-init.service" ];
+      };
     };
 
-    environment.etc = {
-      "searxng/limiter.toml" = lib.mkIf (cfg.limiterSettings != { }) {
-        source = limiterSettingsFile;
-      };
-      "searxng/favicons.toml" = lib.mkIf (cfg.faviconsSettings != { }) {
-        source = faviconsSettingsFile;
+    users = {
+      groups.searx = { };
+      users.searx = {
+        description = "Searx daemon user";
+        group = "searx";
+        isSystemUser = true;
       };
     };
   };
