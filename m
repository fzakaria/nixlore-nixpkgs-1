From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glitchtip: add nginx options
Date: Tue, 01 Jul 2025 11:05:31 +0000
Message-ID: <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
In-Reply-To: <421466@nixpkgs.nixlore.dev>
References: <421466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421466/commits/d3044f8b449a3a91f74b5814e2df94d520593a5a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires changing the depends/requires/after a bit, so that the
main service and the worker share a RuntimeDirectory. Most of the the
code has been copied from paperless which also uses django+gunicorn.
---
 nixos/modules/services/web-apps/glitchtip.nix | 129 +++++++++++++-----
 1 file changed, 96 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
index ecf762c8c29c..efc783c29d9f 100644
--- a/nixos/modules/services/web-apps/glitchtip.nix
+++ b/nixos/modules/services/web-apps/glitchtip.nix
@@ -47,14 +47,20 @@ in
 
       listenAddress = lib.mkOption {
         type = lib.types.str;
-        description = "The address to listen on.";
+        description = ''
+          The address to listen on.
+          This option is ignored when using `nginx.createLocally` as that uses a unix socket.
+        '';
         default = "127.0.0.1";
         example = "0.0.0.0";
       };
 
       port = lib.mkOption {
         type = lib.types.port;
-        description = "The port to listen on.";
+        description = ''
+          The port to listen on.
+          This option is ignored when using `nginx.createLocally` as that uses a unix socket.
+        '';
         default = 8000;
       };
 
@@ -131,6 +137,24 @@ in
         '';
       };
 
+      nginx = {
+        createLocally = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = "Whether to enable and configure a local Nginx server.";
+        };
+
+        domain = lib.mkOption {
+          type = lib.types.str;
+          example = "glitchtip.example.com";
+          description = ''
+            Domain under which GlitchTip will be reachable.
+            In contrast to `settings.GLITCHTIP_DOMAIN` this option has no protocol.
+            It will also set `settings.GLITCHTIP_DOMAIN` with the `https://` protocol.
+          '';
+        };
+      };
+
       redis.createLocally = lib.mkOption {
         type = lib.types.bool;
         default = true;
@@ -154,37 +178,37 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    services.glitchtip.settings = {
-      DEBUG = lib.mkDefault 0;
-      DEBUG_TOOLBAR = lib.mkDefault 0;
-      PYTHONPATH = "${python.pkgs.makePythonPath pkg.propagatedBuildInputs}:${pkg}/lib/glitchtip";
-      DATABASE_URL = lib.mkIf cfg.database.createLocally "postgresql://@/glitchtip";
-      REDIS_URL = lib.mkIf cfg.redis.createLocally "unix://${config.services.redis.servers.glitchtip.unixSocket}";
-      CELERY_BROKER_URL = lib.mkIf cfg.redis.createLocally "redis+socket://${config.services.redis.servers.glitchtip.unixSocket}";
-      GLITCHTIP_VERSION = pkg.version;
+    warnings =
+      lib.optional (cfg.nginx.createLocally -> (cfg.listenAddress != "127.0.0.1" || cfg.port != 8000))
+        "When services.glitchtip.nginx.createLocally is turned on, services.glitchtip.listenAddress and services.glitchtip.port have no effect.";
+
+    services.glitchtip = {
+      gunicorn.extraArgs = lib.mkMerge [
+        (lib.mkIf (!cfg.nginx.createLocally) [
+          "--bind=${cfg.listenAddress}:${toString cfg.port}"
+        ])
+        (lib.mkIf cfg.nginx.createLocally [
+          "--bind=/run/glitchtip/glitchtip.sock"
+          "--keep-alive=65"
+        ])
+      ];
+      settings = {
+        DEBUG = lib.mkDefault 0;
+        DEBUG_TOOLBAR = lib.mkDefault 0;
+        PYTHONPATH = "${python.pkgs.makePythonPath pkg.propagatedBuildInputs}:${pkg}/lib/glitchtip";
+        DATABASE_URL = lib.mkIf cfg.database.createLocally "postgresql://@/glitchtip";
+        REDIS_URL = lib.mkIf cfg.redis.createLocally "unix://${config.services.redis.servers.glitchtip.unixSocket}";
+        CELERY_BROKER_URL = lib.mkIf cfg.redis.createLocally "redis+socket://${config.services.redis.servers.glitchtip.unixSocket}";
+        GLITCHTIP_DOMAIN = lib.mkIf cfg.nginx.createLocally "https://${cfg.nginx.domain}";
+        GLITCHTIP_VERSION = pkg.version;
+      };
     };
 
     systemd.services =
       let
-        commonService = {
-          wantedBy = [ "multi-user.target" ];
-
-          wants = [ "network-online.target" ];
-          requires =
-            lib.optional cfg.database.createLocally "postgresql.target"
-            ++ lib.optional cfg.redis.createLocally "redis-glitchtip.service";
-          after =
-            [ "network-online.target" ]
-            ++ lib.optional cfg.database.createLocally "postgresql.target"
-            ++ lib.optional cfg.redis.createLocally "redis-glitchtip.service";
-
-          inherit environment;
-        };
-
         commonServiceConfig = {
           User = cfg.user;
           Group = cfg.group;
-          RuntimeDirectory = "glitchtip";
           StateDirectory = "glitchtip";
           EnvironmentFile = cfg.environmentFiles;
           WorkingDirectory = "${pkg}/lib/glitchtip";
@@ -224,26 +248,41 @@ in
         };
       in
       {
-        glitchtip = commonService // {
+        glitchtip = {
           description = "GlitchTip";
+          inherit environment;
+          bindsTo = [ "glitchtip-worker.service" ];
+          requires =
+            lib.optional cfg.database.createLocally "postgresql.target"
+            ++ lib.optional cfg.redis.createLocally "redis-glitchtip.service"
+            ++ lib.optional cfg.nginx.createLocally "glitchtip.socket";
+          after =
+            [
+              "glitchtip-worker.service"
+              "network-online.target"
+            ]
+            ++ lib.optional cfg.database.createLocally "postgresql.service"
+            ++ lib.optional cfg.redis.createLocally "redis-glitchtip.service"
+            ++ lib.optional cfg.nginx.createLocally "glitchtip.socket";
+          wants = [ "network-online.target" ];
 
-          preStart = ''
-            ${lib.getExe pkg} migrate
-          '';
+          preStart = "${lib.getExe pkg} migrate";
 
           serviceConfig = commonServiceConfig // {
             ExecStart = ''
               ${lib.getExe python.pkgs.gunicorn} \
-                --bind=${cfg.listenAddress}:${toString cfg.port} \
                 ${lib.concatStringsSep " " cfg.gunicorn.extraArgs} \
                 glitchtip.wsgi
             '';
+            RuntimeDirectory = "glitchtip";
           };
         };
 
-        glitchtip-worker = commonService // {
+        glitchtip-worker = {
           description = "GlitchTip Job Runner";
-
+          inherit environment;
+          wants = [ "glitchtip.service" ];
+          wantedBy = [ "multi-user.target" ];
           serviceConfig = commonServiceConfig // {
             ExecStart = ''
               ${lib.getExe python.pkgs.celery} \
@@ -255,6 +294,30 @@ in
         };
       };
 
+    systemd.sockets = lib.mkIf cfg.nginx.createLocally {
+      glitchtip.socketConfig = {
+        ListenStream = "/run/glitchtip/glitchtip.sock";
+        SocketUser = "nginx";
+      };
+    };
+
+    services.nginx = lib.mkIf cfg.nginx.createLocally {
+      enable = true;
+      upstreams.glitchtip.servers."unix:/run/glitchtip/glitchtip.sock" = { };
+      virtualHosts.${cfg.nginx.domain} = {
+        forceSSL = lib.mkDefault true;
+        locations = {
+          "/".proxyPass = "http://glitchtip";
+          "/static/" = {
+            root = cfg.package;
+            extraConfig = ''
+              rewrite ^/(.*)$ /lib/glitchtip/$1 break;
+            '';
+          };
+        };
+      };
+    };
+
     services.postgresql = lib.mkIf cfg.database.createLocally {
       enable = true;
       ensureDatabases = [ "glitchtip" ];
