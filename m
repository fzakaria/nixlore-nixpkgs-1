From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/49] nixos/services.resolved: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:25 +0000
Message-ID: <369420.patch.755f7d3c6d11@nixpkgs.nixlore.dev>
In-Reply-To: <369420@nixpkgs.nixlore.dev>
References: <369420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369420/commits/755f7d3c6d1146c2155ef804f0cd58c42c4c93e8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 52 +++++++++++++-------------
 1 file changed, 25 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 987480521d1c..8cf3ecc2d897 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -4,8 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
 let
   cfg = config.services.resolved;
 
@@ -13,11 +11,11 @@ let
 
   resolvedConf = ''
     [Resolve]
-    ${optionalString (
+    ${lib.optionalString (
       config.networking.nameservers != [ ]
-    ) "DNS=${concatStringsSep " " config.networking.nameservers}"}
-    ${optionalString (cfg.fallbackDns != null) "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
-    ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
+    ) "DNS=${lib.concatStringsSep " " config.networking.nameservers}"}
+    ${lib.optionalString (cfg.fallbackDns != null) "FallbackDNS=${lib.concatStringsSep " " cfg.fallbackDns}"}
+    ${lib.optionalString (cfg.domains != [ ]) "Domains=${lib.concatStringsSep " " cfg.domains}"}
     LLMNR=${cfg.llmnr}
     DNSSEC=${cfg.dnssec}
     DNSOverTLS=${cfg.dnsovertls}
@@ -29,9 +27,9 @@ in
 
   options = {
 
-    services.resolved.enable = mkOption {
+    services.resolved.enable = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Whether to enable the systemd DNS resolver daemon, `systemd-resolved`.
 
@@ -39,13 +37,13 @@ in
       '';
     };
 
-    services.resolved.fallbackDns = mkOption {
+    services.resolved.fallbackDns = lib.mkOption {
       default = null;
       example = [
         "8.8.8.8"
         "2001:4860:4860::8844"
       ];
-      type = types.nullOr (types.listOf types.str);
+      type = lib.types.nullOr (lib.types.listOf lib.types.str);
       description = ''
         A list of IPv4 and IPv6 addresses to use as the fallback DNS servers.
         If this option is null, a compiled-in list of DNS servers is used instead.
@@ -53,11 +51,11 @@ in
       '';
     };
 
-    services.resolved.domains = mkOption {
+    services.resolved.domains = lib.mkOption {
       default = config.networking.search;
-      defaultText = literalExpression "config.networking.search";
+      defaultText = lib.literalExpression "config.networking.search";
       example = [ "example.com" ];
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       description = ''
         A list of domains. These domains are used as search suffixes
         when resolving single-label host names (domain names which
@@ -71,10 +69,10 @@ in
       '';
     };
 
-    services.resolved.llmnr = mkOption {
+    services.resolved.llmnr = lib.mkOption {
       default = "true";
       example = "false";
-      type = types.enum [
+      type = lib.types.enum [
         "true"
         "resolve"
         "false"
@@ -90,10 +88,10 @@ in
       '';
     };
 
-    services.resolved.dnssec = mkOption {
+    services.resolved.dnssec = lib.mkOption {
       default = "false";
       example = "true";
-      type = types.enum [
+      type = lib.types.enum [
         "true"
         "allow-downgrade"
         "false"
@@ -123,10 +121,10 @@ in
       '';
     };
 
-    services.resolved.dnsovertls = mkOption {
+    services.resolved.dnsovertls = lib.mkOption {
       default = "false";
       example = "true";
-      type = types.enum [
+      type = lib.types.enum [
         "true"
         "opportunistic"
         "false"
@@ -150,15 +148,15 @@ in
       '';
     };
 
-    services.resolved.extraConfig = mkOption {
+    services.resolved.extraConfig = lib.mkOption {
       default = "";
-      type = types.lines;
+      type = lib.types.lines;
       description = ''
         Extra config to append to resolved.conf.
       '';
     };
 
-    boot.initrd.services.resolved.enable = mkOption {
+    boot.initrd.services.resolved.enable = lib.mkOption {
       default = config.boot.initrd.systemd.network.enable;
       defaultText = "config.boot.initrd.systemd.network.enable";
       description = ''
@@ -169,8 +167,8 @@ in
 
   };
 
-  config = mkMerge [
-    (mkIf cfg.enable {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
 
       assertions = [
         {
@@ -184,7 +182,7 @@ in
       # add resolve to nss hosts database if enabled and nscd enabled
       # system.nssModules is configured in nixos/modules/system/boot/systemd.nix
       # added with order 501 to allow modules to go before with mkBefore
-      system.nssDatabases.hosts = (mkOrder 501 [ "resolve [!UNAVAIL=return]" ]);
+      system.nssDatabases.hosts = (lib.mkOrder 501 [ "resolve [!UNAVAIL=return]" ]);
 
       systemd.additionalUpstreamSystemUnits = [
         "systemd-resolved.service"
@@ -204,7 +202,7 @@ in
           # https://www.freedesktop.org/software/systemd/man/systemd-resolved.html#/etc/resolv.conf
           "resolv.conf".source = "/run/systemd/resolve/stub-resolv.conf";
         }
-        // optionalAttrs dnsmasqResolve {
+        // lib.optionalAttrs dnsmasqResolve {
           "dnsmasq-resolv.conf".source = "/run/systemd/resolve/resolv.conf";
         };
 
@@ -215,7 +213,7 @@ in
 
     })
 
-    (mkIf config.boot.initrd.services.resolved.enable {
+    (lib.mkIf config.boot.initrd.services.resolved.enable {
 
       assertions = [
         {
