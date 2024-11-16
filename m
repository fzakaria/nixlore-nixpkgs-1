From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/rss-bridge: add package option and option for caddy as virtualhost
Date: Sat, 16 Nov 2024 17:12:13 +0000
Message-ID: <356516.patch.ea5d3f44eee7@nixpkgs.nixlore.dev>
In-Reply-To: <356516@nixpkgs.nixlore.dev>
References: <356516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356516/commits/ea5d3f44eee74d040ec5517b1c60b336281f1f84
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also includes a 25.05 release note entry for that
---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 .../modules/services/web-apps/rss-bridge.nix  | 41 ++++++++++++++++---
 2 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 5c5b2470e2d3..644b4ddca95c 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -146,6 +146,8 @@
 
 - `networking.wireguard` now has an optional networkd backend. It is enabled by default when `networking.useNetworkd` is enabled, and it can be enabled alongside scripted networking with `networking.wireguard.useNetworkd`. Some `networking.wireguard` options have slightly different behavior with the networkd and script-based backends, documented in each option.
 
+- `services.rss-bridge` now has a `package` option as well as support for `caddy` as reverse proxy.
+
 - `services.avahi.ipv6` now defaults to true.
 
 - `bind.cacheNetworks` now only controls access for recursive queries, where it previously controlled access for all queries.
diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
index 1912fee7e1db..0df50e3de53b 100644
--- a/nixos/modules/services/web-apps/rss-bridge.nix
+++ b/nixos/modules/services/web-apps/rss-bridge.nix
@@ -11,6 +11,7 @@ let
     mkEnableOption
     mkIf
     mkOption
+    mkPackageOption
     mkRenamedOptionModule
     types
     ;
@@ -61,7 +62,8 @@ in
 
       user = mkOption {
         type = types.str;
-        default = "nginx";
+        default = if cfg.virtualHostType == null then "rss-bridge" else cfg.virtualHostType;
+        defaultText = "{option}`config.services.rss-bridge.virtualHostType` or \"rss-bridge\"";
         description = ''
           User account under which both the service and the web-application run.
         '';
@@ -69,12 +71,15 @@ in
 
       group = mkOption {
         type = types.str;
-        default = "nginx";
+        default = if cfg.virtualHostType == null then "rss-bridge" else cfg.virtualHostType;
+        defaultText = "{option}`config.services.rss-bridge.virtualHostType` or \"rss-bridge\"";
         description = ''
           Group under which the web-application run.
         '';
       };
 
+      package = mkPackageOption pkgs "rss-bridge" { };
+
       pool = mkOption {
         type = types.str;
         default = poolName;
@@ -98,7 +103,20 @@ in
         type = types.nullOr types.str;
         default = "rss-bridge";
         description = ''
-          Name of the nginx virtualhost to use and setup. If null, do not setup any virtualhost.
+          Name of the nginx or caddy virtualhost to use and setup. If null, do not setup any virtualhost.
+        '';
+      };
+
+      virtualHostType = mkOption {
+        type = types.nullOr (
+          types.enum [
+            "nginx"
+            "caddy"
+          ]
+        );
+        default = "nginx";
+        description = ''
+          Type of virtualhost to use and setup. If null, do not setup any virtualhost.
         '';
       };
 
@@ -171,11 +189,11 @@ in
       };
     };
 
-    services.nginx = mkIf (cfg.virtualHost != null) {
+    services.nginx = mkIf (cfg.virtualHost != null && cfg.virtualHostType == "nginx") {
       enable = true;
       virtualHosts = {
         ${cfg.virtualHost} = {
-          root = "${pkgs.rss-bridge}";
+          root = "${cfg.package}";
 
           locations."/" = {
             tryFiles = "$uri /index.php$is_args$args";
@@ -193,6 +211,19 @@ in
         };
       };
     };
+
+    services.caddy = mkIf (cfg.virtualHost != null && cfg.virtualHostType == "caddy") {
+      enable = true;
+      virtualHosts.${cfg.virtualHost} = {
+        extraConfig = ''
+          root * ${cfg.package}
+          file_server
+          php_fastcgi unix/${config.services.phpfpm.pools.${cfg.pool}.socket} {
+          ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "  env ${n} \"${v}\"") cfgEnv)}
+          }
+        '';
+      };
+    };
   };
 
   meta.maintainers = with lib.maintainers; [ quantenzitrone ];
