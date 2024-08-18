From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] nixos/networking.resolvconf: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:29 +0000
Message-ID: <335603.patch.c39ad4446245@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/c39ad4446245f73593a3a3e4a6153a588c298ee7
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/resolvconf.nix | 64 ++++++++++++++---------------
 1 file changed, 30 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
index 002a06be39a3..9fee272410dc 100644
--- a/nixos/modules/config/resolvconf.nix
+++ b/nixos/modules/config/resolvconf.nix
@@ -1,17 +1,13 @@
 # /etc files related to networking, such as /etc/services.
-
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.networking.resolvconf;
 
   resolvconfOptions = cfg.extraOptions
-    ++ optional cfg.dnsSingleRequest "single-request"
-    ++ optional cfg.dnsExtensionMechanism "edns0"
-    ++ optional cfg.useLocalResolver "trust-ad";
+    ++ lib.optional cfg.dnsSingleRequest "single-request"
+    ++ lib.optional cfg.dnsExtensionMechanism "edns0"
+    ++ lib.optional cfg.useLocalResolver "trust-ad";
 
   configText =
     ''
@@ -19,46 +15,46 @@ let
       # a collision with an apparently unrelated environment
       # variable with the same name exported by dhcpcd.
       interface_order='lo lo[0-9]*'
-    '' + optionalString config.services.nscd.enable ''
+    '' + lib.optionalString config.services.nscd.enable ''
       # Invalidate the nscd cache whenever resolv.conf is
       # regenerated.
       libc_restart='/run/current-system/systemd/bin/systemctl try-restart --no-block nscd.service 2> /dev/null'
-    '' + optionalString (length resolvconfOptions > 0) ''
+    '' + lib.optionalString (lib.length resolvconfOptions > 0) ''
       # Options as described in resolv.conf(5)
-      resolv_conf_options='${concatStringsSep " " resolvconfOptions}'
-    '' + optionalString cfg.useLocalResolver ''
+      resolv_conf_options='${lib.concatStringsSep " " resolvconfOptions}'
+    '' + lib.optionalString cfg.useLocalResolver ''
       # This hosts runs a full-blown DNS resolver.
-      name_servers='127.0.0.1${optionalString config.networking.enableIPv6 " ::1"}'
+      name_servers='127.0.0.1${lib.optionalString config.networking.enableIPv6 " ::1"}'
     '' + cfg.extraConfig;
 
 in
 
 {
   imports = [
-    (mkRenamedOptionModule [ "networking" "dnsSingleRequest" ] [ "networking" "resolvconf" "dnsSingleRequest" ])
-    (mkRenamedOptionModule [ "networking" "dnsExtensionMechanism" ] [ "networking" "resolvconf" "dnsExtensionMechanism" ])
-    (mkRenamedOptionModule [ "networking" "extraResolvconfConf" ] [ "networking" "resolvconf" "extraConfig" ])
-    (mkRenamedOptionModule [ "networking" "resolvconfOptions" ] [ "networking" "resolvconf" "extraOptions" ])
-    (mkRemovedOptionModule [ "networking" "resolvconf" "useHostResolvConf" ] "This option was never used for anything anyways")
+    (lib.mkRenamedOptionModule [ "networking" "dnsSingleRequest" ] [ "networking" "resolvconf" "dnsSingleRequest" ])
+    (lib.mkRenamedOptionModule [ "networking" "dnsExtensionMechanism" ] [ "networking" "resolvconf" "dnsExtensionMechanism" ])
+    (lib.mkRenamedOptionModule [ "networking" "extraResolvconfConf" ] [ "networking" "resolvconf" "extraConfig" ])
+    (lib.mkRenamedOptionModule [ "networking" "resolvconfOptions" ] [ "networking" "resolvconf" "extraOptions" ])
+    (lib.mkRemovedOptionModule [ "networking" "resolvconf" "useHostResolvConf" ] "This option was never used for lib.anything lib.anyways")
   ];
 
   options = {
 
     networking.resolvconf = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = !(config.environment.etc ? "resolv.conf");
-        defaultText = literalExpression ''!(config.environment.etc ? "resolv.conf")'';
+        defaultText = lib.literalExpression ''!(config.environment.etc ? "resolv.conf")'';
         description = ''
           Whether DNS configuration is managed by resolvconf.
         '';
       };
 
-      package = mkOption {
-        type = types.package;
+      package = lib.mkOption {
+        type = lib.types.package;
         default = pkgs.openresolv;
-        defaultText = literalExpression "pkgs.openresolv";
+        defaultText = lib.literalExpression "pkgs.openresolv";
         description = ''
           The package that provides the system-wide resolvconf command. Defaults to `openresolv`
           if this module is enabled. Otherwise, can be used by other modules (for example {option}`services.resolved`) to
@@ -69,7 +65,7 @@ in
       };
 
       dnsSingleRequest = lib.mkOption {
-        type = types.bool;
+        type = lib.types.bool;
         default = false;
         description = ''
           Recent versions of glibc will issue both ipv4 (A) and ipv6 (AAAA)
@@ -81,8 +77,8 @@ in
         '';
       };
 
-      dnsExtensionMechanism = mkOption {
-        type = types.bool;
+      dnsExtensionMechanism = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Enable the `edns0` option in {file}`resolv.conf`. With
@@ -92,8 +88,8 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         example = "libc=NO";
         description = ''
@@ -101,8 +97,8 @@ in
         '';
       };
 
-      extraOptions = mkOption {
-        type = types.listOf types.str;
+      extraOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
         example = [ "ndots:1" "rotate" ];
         description = ''
@@ -110,8 +106,8 @@ in
         '';
       };
 
-      useLocalResolver = mkOption {
-        type = types.bool;
+      useLocalResolver = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Use local DNS server for resolving.
@@ -122,7 +118,7 @@ in
 
   };
 
-  config = mkMerge [
+  config = lib.mkMerge [
     {
       environment.etc."resolvconf.conf".text =
         if !cfg.enable then
@@ -135,7 +131,7 @@ in
         else configText;
     }
 
-    (mkIf cfg.enable {
+    (lib.mkIf cfg.enable {
       networking.resolvconf.package = pkgs.openresolv;
 
       environment.systemPackages = [ cfg.package ];
