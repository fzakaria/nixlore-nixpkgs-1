From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: fix all imports nginx/vhost-options.nix to treat it like a proper module
Date: Wed, 02 Oct 2024 11:36:42 +0000
Message-ID: <345913.patch.a047c98140f3@nixpkgs.nixlore.dev>
In-Reply-To: <345913@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913/commits/a047c98140f3c79ab8e2b728d823cbbbfd2509c0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/radicle.nix       | 16 ++++++------
 .../modules/services/monitoring/librenms.nix  |  6 +----
 .../modules/services/networking/fedimintd.nix |  7 +++--
 nixos/modules/services/web-apps/agorakit.nix  |  4 +--
 nixos/modules/services/web-apps/akkoma.nix    |  2 +-
 .../services/web-apps/anuko-time-tracker.nix  |  5 +---
 nixos/modules/services/web-apps/bookstack.nix |  5 +---
 nixos/modules/services/web-apps/davis.nix     |  4 +--
 nixos/modules/services/web-apps/dolibarr.nix  | 26 ++++++++++---------
 nixos/modules/services/web-apps/fluidd.nix    |  2 +-
 nixos/modules/services/web-apps/gancio.nix    | 17 ++++++------
 nixos/modules/services/web-apps/jirafeau.nix  |  2 +-
 nixos/modules/services/web-apps/mainsail.nix  |  2 +-
 nixos/modules/services/web-apps/matomo.nix    | 24 +++++++++--------
 nixos/modules/services/web-apps/misskey.nix   |  2 +-
 nixos/modules/services/web-apps/monica.nix    |  5 +---
 nixos/modules/services/web-apps/movim.nix     |  2 +-
 nixos/modules/services/web-apps/pixelfed.nix  |  2 +-
 nixos/modules/services/web-apps/slskd.nix     |  2 +-
 nixos/modules/services/web-apps/snipe-it.nix  |  5 +---
 nixos/modules/services/web-apps/zabbix.nix    |  2 +-
 .../services/web-servers/nginx/default.nix    |  2 +-
 22 files changed, 65 insertions(+), 79 deletions(-)

diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index cd7a2452223a..cf8430eb2a0d 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -209,15 +209,14 @@ in
         };
         nginx = lib.mkOption {
           # Type of a single virtual host, or null.
-          type = lib.types.nullOr (lib.types.submodule (
-            lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
-              options.serverName = {
-                default = "radicle-${config.networking.hostName}.${config.networking.domain}";
-                defaultText = "radicle-\${config.networking.hostName}.\${config.networking.domain}";
-              };
-            }
-          ));
+          type = lib.types.nullOr (lib.types.submodule
+            (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
           default = null;
+          defaultText = ''
+            {
+              serverName = "radicle-''${config.networking.hostName}.''${config.networking.domain}";
+            }
+          '';
           example = lib.literalExpression ''
             {
               serverAliases = [
@@ -333,6 +332,7 @@ in
           {
             forceSSL = lib.mkDefault true;
             enableACME = lib.mkDefault true;
+            serverName = lib.mkDefault "radicle-${config.networking.hostName}.${config.networking.domain}";
             locations."/" = {
               proxyPass = "http://${cfg.httpd.listenAddress}:${toString cfg.httpd.listenPort}";
               recommendedProxySettings = true;
diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index b06dbe66fbde..c2c659e74ab4 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -197,11 +197,7 @@ in
     };
 
     nginx = mkOption {
-      type = types.submodule (
-        recursiveUpdate
-          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
-          { }
-      );
+      type = types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = { };
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
index c7d93854e21a..2ed1818a4f7e 100644
--- a/nixos/modules/services/networking/fedimintd.nix
+++ b/nixos/modules/services/networking/fedimintd.nix
@@ -166,11 +166,10 @@ let
             description = "Path to host the API on and forward to the daemon's api port";
           };
           config = mkOption {
-            type = types.submodule (
-              recursiveUpdate (import ../web-servers/nginx/vhost-options.nix {
+            type = types.submodule
+              (lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
                 inherit config lib;
-              }) { }
-            );
+              });
             default = { };
             description = "Overrides to the nginx vhost section for api";
           };
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index ed4a0a7dc4ab..3b01328dea62 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -205,9 +205,9 @@ in
 
     nginx = mkOption {
       type = types.submodule (
-        recursiveUpdate (import ../web-servers/nginx/vhost-options.nix {
+        lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
           inherit config lib;
-        }) { }
+        }
       );
       default = { };
       example = ''
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 17c221778d89..2f01570a005e 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -942,7 +942,7 @@ in {
 
       nginx = mkOption {
         type = with types; nullOr (submodule
-          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
+          (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
         default = null;
         description = ''
           Extra configuration for the nginx virtual host of Akkoma.
diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
index 75f3d66b2f99..1fc474431bc6 100644
--- a/nixos/modules/services/web-apps/anuko-time-tracker.nix
+++ b/nixos/modules/services/web-apps/anuko-time-tracker.nix
@@ -121,10 +121,7 @@ in
     };
 
     nginx = lib.mkOption {
-      type = lib.types.submodule (
-        lib.recursiveUpdate
-          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {}
-      );
+      type = lib.types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = {};
       example = lib.literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index 21948fd310d6..fa8012c78602 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -195,10 +195,7 @@ in {
     };
 
     nginx = mkOption {
-      type = types.submodule (
-        recursiveUpdate
-          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {}
-      );
+      type = types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = {};
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 621f2ff20e2b..495ee7e94c60 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -220,9 +220,7 @@ in
     };
 
     nginx = lib.mkOption {
-      type = lib.types.submodule (
-        lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) { }
-      );
+      type = lib.types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = null;
       example = ''
         {
diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
index 3f9f853e3b25..8f113d41f958 100644
--- a/nixos/modules/services/web-apps/dolibarr.nix
+++ b/nixos/modules/services/web-apps/dolibarr.nix
@@ -137,17 +137,15 @@ in
     };
 
     nginx = mkOption {
-      type = types.nullOr (types.submodule (
-        lib.recursiveUpdate
-          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
-          {
-            # enable encryption by default,
-            # as sensitive login and Dolibarr (ERP) data should not be transmitted in clear text.
-            options.forceSSL.default = true;
-            options.enableACME.default = true;
-          }
-      ));
+      type = types.nullOr (types.submodule
+        (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
       default = null;
+      defaultText = ''
+        {
+          forceSSL = true;
+          enableACME = true;
+        }
+      '';
       example = lib.literalExpression ''
         {
           serverAliases = [
@@ -247,7 +245,11 @@ in
     services.nginx.enable = mkIf (cfg.nginx != null) true;
     services.nginx.virtualHosts."${cfg.domain}" = mkIf (cfg.nginx != null) (lib.mkMerge [
       cfg.nginx
-      ({
+      {
+        # enable encryption by default,
+        # as sensitive login and Dolibarr (ERP) data should not be transmitted in clear text.
+        forceSSL = lib.mkDefault true;
+        enableACME = lib.mkDefault true;
         root = lib.mkForce "${package}/htdocs";
         locations."/".index = "index.php";
         locations."~ [^/]\\.php(/|$)" = {
@@ -256,7 +258,7 @@ in
             fastcgi_pass unix:${config.services.phpfpm.pools.dolibarr.socket};
           '';
         };
-      })
+      }
     ]);
 
     systemd.services."phpfpm-dolibarr".after = mkIf cfg.database.createLocally [ "mysql.service" ];
diff --git a/nixos/modules/services/web-apps/fluidd.nix b/nixos/modules/services/web-apps/fluidd.nix
index f30127dd17ad..9fbabf7c8df4 100644
--- a/nixos/modules/services/web-apps/fluidd.nix
+++ b/nixos/modules/services/web-apps/fluidd.nix
@@ -18,7 +18,7 @@ in
 
     nginx = mkOption {
       type = types.submodule
-        (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+        (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = { };
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index fa55db762c46..06b979b44584 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -153,15 +153,14 @@ in
     };
 
     nginx = mkOption {
-      type = types.submodule (
-        lib.recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
-          # enable encryption by default,
-          # as sensitive login credentials should not be transmitted in clear text.
-          options.forceSSL.default = true;
-          options.enableACME.default = true;
-        }
-      );
+      type = types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = { };
+      defaultText = ''
+        {
+          enableACME = true;
+          forceSSL = true;
+        }
+      '';
       example = {
         enableACME = false;
         forceSSL = false;
@@ -267,6 +266,8 @@ in
       virtualHosts."${cfg.settings.hostname}" = mkMerge [
         cfg.nginx
         {
+          enableACME = lib.mkDefault true;
+          forceSSL = lib.mkDefault true;
           locations = {
             "/" = {
               index = "index.html";
diff --git a/nixos/modules/services/web-apps/jirafeau.nix b/nixos/modules/services/web-apps/jirafeau.nix
index 12a228f41d3d..5df70d46fd8f 100644
--- a/nixos/modules/services/web-apps/jirafeau.nix
+++ b/nixos/modules/services/web-apps/jirafeau.nix
@@ -80,7 +80,7 @@ in
 
     nginxConfig = mkOption {
       type = types.submodule
-        (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+        (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = {};
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/mainsail.nix b/nixos/modules/services/web-apps/mainsail.nix
index cfe4c5250b55..2466efe3cf03 100644
--- a/nixos/modules/services/web-apps/mainsail.nix
+++ b/nixos/modules/services/web-apps/mainsail.nix
@@ -18,7 +18,7 @@ in
 
     nginx = mkOption {
       type = types.submodule
-        (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+        (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = { };
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 722745dbdb5d..c40204b0acc6 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -78,18 +78,15 @@ in {
       };
 
       nginx = mkOption {
-        type = types.nullOr (types.submodule (
-          recursiveUpdate
-            (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
-            {
-              # enable encryption by default,
-              # as sensitive login and Matomo data should not be transmitted in clear text.
-              options.forceSSL.default = true;
-              options.enableACME.default = true;
-            }
-        )
-        );
+        type = types.nullOr (types.submodule
+          (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
         default = null;
+        defaultText = ''
+          {
+            forceSSL = true;
+            enableACME = true;
+          }
+        '';
         example = literalExpression ''
           {
             serverAliases = [
@@ -263,6 +260,11 @@ in {
       # https://fralef.me/piwik-hardening-with-nginx-and-php-fpm.html
       # https://github.com/perusio/piwik-nginx
       "${cfg.hostname}" = mkMerge [ cfg.nginx {
+        # enable encryption by default,
+        # as sensitive login and Matomo data should not be transmitted in clear text.
+        forceSSL = lib.mkDefault true;
+        enableACME = lib.mkDefault true;
+
         # don't allow to override the root easily, as it will almost certainly break Matomo.
         # disadvantage: not shown as default in docs.
         root = mkForce "${cfg.package}/share";
diff --git a/nixos/modules/services/web-apps/misskey.nix b/nixos/modules/services/web-apps/misskey.nix
index 8a5c4bd92766..c35f2da26f54 100644
--- a/nixos/modules/services/web-apps/misskey.nix
+++ b/nixos/modules/services/web-apps/misskey.nix
@@ -231,7 +231,7 @@ in
         webserver = lib.mkOption {
           type = lib.types.attrTag {
             nginx = lib.mkOption {
-              type = lib.types.submodule (import ../web-servers/nginx/vhost-options.nix);
+              type = lib.types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
               default = { };
               description = ''
                 Extra configuration for the nginx virtual host of Misskey.
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 6774e2c9bb46..043fdfebd63f 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -197,10 +197,7 @@ in {
     };
 
     nginx = mkOption {
-      type = types.submodule (
-        recursiveUpdate
-        (import ../web-servers/nginx/vhost-options.nix {inherit config lib;}) {}
-      );
+      type = types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix {inherit config lib;});
       default = {};
       example = ''
         {
diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 51c3156fef06..54eb58f5a72c 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -402,7 +402,7 @@ in
 
       nginx = mkOption {
         type = with types; nullOr (submodule
-          (import ../web-servers/nginx/vhost-options.nix {
+          (lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
             inherit config lib;
           }));
         default = null;
diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 62db479da3d4..abdb09a9b75d 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -95,7 +95,7 @@ in {
 
       nginx = mkOption {
         type = types.nullOr (types.submodule
-          (import ../web-servers/nginx/vhost-options.nix {
+          (lib.modules.importApply ../web-servers/nginx/vhost-options.nix {
             inherit config lib;
           }));
         default = null;
diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 7d4bc66c7399..350bc643794b 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -31,7 +31,7 @@ in {
     };
 
     nginx = mkOption {
-      type = types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; });
+      type = types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = {};
       example = lib.literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
index e9a68006ae64..8cf391c38a82 100644
--- a/nixos/modules/services/web-apps/snipe-it.nix
+++ b/nixos/modules/services/web-apps/snipe-it.nix
@@ -217,10 +217,7 @@ in {
     };
 
     nginx = mkOption {
-      type = types.submodule (
-        recursiveUpdate
-          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {}
-      );
+      type = types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
       default = {};
       example = literalExpression ''
         {
diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
index 3463148b30e0..98cf54432e7f 100644
--- a/nixos/modules/services/web-apps/zabbix.nix
+++ b/nixos/modules/services/web-apps/zabbix.nix
@@ -208,7 +208,7 @@ in
       };
 
       nginx.virtualHost = mkOption {
-        type = types.submodule (import ../web-servers/nginx/vhost-options.nix);
+        type = types.submodule (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; });
         example = literalExpression ''
           {
             forceSSL = true;
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 43e9e97384e6..39165cb80f7a 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1138,7 +1138,7 @@ in
           At least one of services.nginx.resolver.ipv4 and services.nginx.resolver.ipv6 must be true.
         '';
       }
-    ] ++ lib.flatten (map (host: host.assertions) (lib.attrValues virtualHosts))
+    ] ++ concatMap (host: host.assertions) (lib.attrValues virtualHosts)
     ++ map (name: mkCertOwnershipAssertion {
       cert = config.security.acme.certs.${name};
       groups = config.users.groups;
