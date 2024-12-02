From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/53] nixos/services.ndppd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:35 +0000
Message-ID: <361256.patch.c968eed5ca27@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/c968eed5ca275ba3e992df5620602706791e6164
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ndppd.nix | 75 ++++++++++-----------
 1 file changed, 36 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/networking/ndppd.nix b/nixos/modules/services/networking/ndppd.nix
index 102bf1160cd0..db4053b6d9e5 100644
--- a/nixos/modules/services/networking/ndppd.nix
+++ b/nixos/modules/services/networking/ndppd.nix
@@ -1,31 +1,28 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.ndppd;
 
-  render = s: f: concatStringsSep "\n" (mapAttrsToList f s);
+  render = s: f: lib.concatStringsSep "\n" (lib.mapAttrsToList f s);
   prefer = a: b: if a != null then a else b;
 
   ndppdConf = prefer cfg.configFile (pkgs.writeText "ndppd.conf" ''
     route-ttl ${toString cfg.routeTTL}
     ${render cfg.proxies (proxyInterfaceName: proxy: ''
     proxy ${prefer proxy.interface proxyInterfaceName} {
-      router ${boolToString proxy.router}
+      router ${lib.boolToString proxy.router}
       timeout ${toString proxy.timeout}
       ttl ${toString proxy.ttl}
       ${render proxy.rules (ruleNetworkName: rule: ''
       rule ${prefer rule.network ruleNetworkName} {
-        ${rule.method}${optionalString (rule.method == "iface") " ${rule.interface}"}
+        ${rule.method}${lib.optionalString (rule.method == "iface") " ${rule.interface}"}
       }'')}
     }'')}
   '');
 
-  proxy = types.submodule {
+  proxy = lib.types.submodule {
     options = {
-      interface = mkOption {
-        type = types.nullOr types.str;
+      interface = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         description = ''
           Listen for any Neighbor Solicitation messages on this interface,
           and respond to them according to a set of rules.
@@ -33,31 +30,31 @@ let
         '';
         default = null;
       };
-      router = mkOption {
-        type = types.bool;
+      router = lib.mkOption {
+        type = lib.types.bool;
         description = ''
           Turns on or off the router flag for Neighbor Advertisement Messages.
         '';
         default = true;
       };
-      timeout = mkOption {
-        type = types.int;
+      timeout = lib.mkOption {
+        type = lib.types.int;
         description = ''
           Controls how long to wait for a Neighbor Advertisement Message before
           invalidating the entry, in milliseconds.
         '';
         default = 500;
       };
-      ttl = mkOption {
-        type = types.int;
+      ttl = lib.mkOption {
+        type = lib.types.int;
         description = ''
           Controls how long a valid or invalid entry remains in the cache, in
           milliseconds.
         '';
         default = 30000;
       };
-      rules = mkOption {
-        type = types.attrsOf rule;
+      rules = lib.mkOption {
+        type = lib.types.attrsOf rule;
         description = ''
           This is a rule that the target address is to match against. If no netmask
           is provided, /128 is assumed. You may have several rule sections, and the
@@ -68,10 +65,10 @@ let
     };
   };
 
-  rule = types.submodule {
+  rule = lib.types.submodule {
     options = {
-      network = mkOption {
-        type = types.nullOr types.str;
+      network = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         description = ''
           This is the target address is to match against. If no netmask
           is provided, /128 is assumed. The addresses of several rules
@@ -80,8 +77,8 @@ let
         '';
         default = null;
       };
-      method = mkOption {
-        type = types.enum [ "static" "iface" "auto" ];
+      method = lib.mkOption {
+        type = lib.types.enum [ "static" "iface" "auto" ];
         description = ''
           static: Immediately answer any Neighbor Solicitation Messages
             (if they match the IP rule).
@@ -93,8 +90,8 @@ let
         '';
         default = "auto";
       };
-      interface = mkOption {
-        type = types.nullOr types.str;
+      interface = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         description = "Interface to use when method is iface.";
         default = null;
       };
@@ -103,9 +100,9 @@ let
 
 in {
   options.services.ndppd = {
-    enable = mkEnableOption "daemon that proxies NDP (Neighbor Discovery Protocol) messages between interfaces";
-    interface = mkOption {
-      type = types.nullOr types.str;
+    enable = lib.mkEnableOption "daemon that proxies NDP (Neighbor Discovery Protocol) messages between interfaces";
+    interface = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       description = ''
         Interface which is on link-level with router.
         (Legacy option, use services.ndppd.proxies.\<interface\>.rules.\<network\> instead)
@@ -113,8 +110,8 @@ in {
       default = null;
       example = "eth0";
     };
-    network = mkOption {
-      type = types.nullOr types.str;
+    network = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       description = ''
         Network that we proxy.
         (Legacy option, use services.ndppd.proxies.\<interface\>.rules.\<network\> instead)
@@ -122,27 +119,27 @@ in {
       default = null;
       example = "1111::/64";
     };
-    configFile = mkOption {
-      type = types.nullOr types.path;
+    configFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       description = "Path to configuration file.";
       default = null;
     };
-    routeTTL = mkOption {
-      type = types.int;
+    routeTTL = lib.mkOption {
+      type = lib.types.int;
       description = ''
         This tells 'ndppd' how often to reload the route file /proc/net/ipv6_route,
         in milliseconds.
       '';
       default = 30000;
     };
-    proxies = mkOption {
-      type = types.attrsOf proxy;
+    proxies = lib.mkOption {
+      type = lib.types.attrsOf proxy;
       description = ''
         This sets up a listener, that will listen for any Neighbor Solicitation
         messages, and respond to them according to a set of rules.
       '';
       default = {};
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           eth0.rules."1111::/64" = {};
         }
@@ -150,13 +147,13 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
-    warnings = mkIf (cfg.interface != null && cfg.network != null) [ ''
+  config = lib.mkIf cfg.enable {
+    warnings = lib.mkIf (cfg.interface != null && cfg.network != null) [ ''
       The options services.ndppd.interface and services.ndppd.network will probably be removed soon,
       please use services.ndppd.proxies.<interface>.rules.<network> instead.
     '' ];
 
-    services.ndppd.proxies = mkIf (cfg.interface != null && cfg.network != null) {
+    services.ndppd.proxies = lib.mkIf (cfg.interface != null && cfg.network != null) {
       ${cfg.interface}.rules.${cfg.network} = {};
     };
 
