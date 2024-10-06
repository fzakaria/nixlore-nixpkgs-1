From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] nixos/searx: add configureNginx setting to automatically configure nginx with uwsgi over a socket
Date: Sun, 06 Oct 2024 02:01:20 +0000
Message-ID: <346777.patch.e626de7d9aba@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/e626de7d9abaded87601a000d4b4fd18710f4b42
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 97 +++++++++++++++++----
 1 file changed, 79 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 8fe160707962..19429ae1c904 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -62,6 +62,14 @@ in
         description = "Whether to enable Searx, the meta search engine.";
       };
 
+      domain = mkOption {
+        type = types.str;
+        description = ''
+          The domain under which searxng will be served.
+          Right now this is only used with the configureNginx option.
+        '';
+      };
+
       environmentFile = mkOption {
         type = types.nullOr types.path;
         default = null;
@@ -193,6 +201,14 @@ in
         '';
       };
 
+      configureNginx = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to configure nginx as an frontend to uwsgi.
+        '';
+      };
+
       uwsgiConfig = mkOption {
         inherit (options.services.uwsgi.instance) type;
         default = {
@@ -229,40 +245,85 @@ in
     };
 
     services = {
+      nginx = lib.mkIf cfg.configureNginx {
+        enable = true;
+        virtualHosts."${cfg.domain}".locations = {
+          "/" = {
+            recommendedProxySettings = true;
+            recommendedUwsgiSettings = true;
+            uwsgiPass = "unix:${config.services.uwsgi.instance.vassals.searx.socket}";
+            extraConfig = # nginx
+              ''
+                uwsgi_param  HTTP_HOST             $host;
+                uwsgi_param  HTTP_CONNECTION       $http_connection;
+                uwsgi_param  HTTP_X_SCHEME         $scheme;
+                uwsgi_param  HTTP_X_SCRIPT_NAME    ""; # NOTE: When we ever make the path configurable, this must be set to anything not "/"!
+                uwsgi_param  HTTP_X_REAL_IP        $remote_addr;
+                uwsgi_param  HTTP_X_FORWARDED_FOR  $proxy_add_x_forwarded_for;
+              '';
+          };
+          "/static/".alias = lib.mkDefault "${cfg.package}/share/static/";
+        };
+      };
+
       redis.servers.searx = lib.mkIf cfg.redisCreateLocally {
         enable = true;
         user = "searx";
         port = 0;
       };
 
-      searx.settings = {
-        # merge NixOS settings with defaults settings.yml
-        use_default_settings = mkDefault true;
-        redis.url = lib.mkIf cfg.redisCreateLocally "unix://${config.services.redis.servers.searx.unixSocket}";
+      searx = {
+        configureUwsgi = lib.mkIf cfg.configureNginx true;
+        settings = {
+          # merge NixOS settings with defaults settings.yml
+          use_default_settings = mkDefault true;
+          redis.url = lib.mkIf cfg.redisCreateLocally "unix://${config.services.redis.servers.searx.unixSocket}";
+          server.base_url = lib.mkIf cfg.configureNginx "http${
+            lib.optionalString (lib.any lib.id (
+              with config.services.nginx.virtualHosts."${cfg.domain}";
+              [
+                onlySSL
+                addSSL
+                forceSSL
+              ]
+            )) "s"
+          }://${cfg.domain}/";
+          ui.static_use_hash = true;
+        };
       };
 
       uwsgi = mkIf cfg.configureUwsgi {
         enable = true;
         plugins = [ "python3" ];
         instance.type = "emperor";
-        instance.vassals.searx = {
-          type = "normal";
-          strict = true;
-          immediate-uid = "searx";
-          immediate-gid = "searx";
-          lazy-apps = true;
-          enable-threads = true;
-          module = "searx.webapp";
-          env = [
-            "SEARXNG_SETTINGS_PATH=${cfg.settingsFile}"
-          ];
-          buffer-size = 32768;
-          pythonPackages = _: [ cfg.package ];
-        } // cfg.uwsgiConfig;
+        instance.vassals.searx =
+          {
+            type = "normal";
+            strict = true;
+            immediate-uid = "searx";
+            immediate-gid = "searx";
+            lazy-apps = true;
+            enable-threads = true;
+            module = "searx.webapp";
+            env = [
+              "SEARXNG_SETTINGS_PATH=${cfg.settingsFile}"
+            ];
+            buffer-size = 32768;
+            pythonPackages = _: [ cfg.package ];
+          }
+          // lib.optionalAttrs cfg.configureNginx {
+            socket = "/run/searx/uwsgi.sock";
+            chmod-socket = "660";
+          }
+          // cfg.uwsgiConfig;
       };
     };
 
     systemd.services = {
+      nginx = lib.mkIf cfg.configureNginx {
+        serviceConfig.SupplementaryGroups = [ "searx" ];
+      };
+
       searx-init = {
         description = "Initialise Searx settings";
         serviceConfig =
