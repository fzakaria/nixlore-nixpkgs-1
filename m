From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/53] nixos/services.pdns-recursor: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:54 +0000
Message-ID: <361256.patch.5089f9b36d68@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/5089f9b36d685554fd1e03fa9f15724681f513f3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/pdns-recursor.nix     | 77 +++++++++----------
 1 file changed, 37 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 3b554c7e31a1..b9ccd376855c 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -4,27 +4,24 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.pdns-recursor;
 
-  oneOrMore = type: with types; either type (listOf type);
+  oneOrMore = type: with lib.types; either type (listOf type);
   valueType =
-    with types;
+    with lib.types;
     oneOf [
       int
       str
       bool
       path
     ];
-  configType = with types; attrsOf (nullOr (oneOrMore valueType));
+  configType = with lib.types; attrsOf (nullOr (oneOrMore valueType));
 
   toBool = val: if val then "yes" else "no";
   serialize =
     val:
-    with types;
+    with lib.types;
     if str.check val then
       val
     else if int.check val then
@@ -39,18 +36,18 @@ let
       "";
 
   configDir = pkgs.writeTextDir "recursor.conf" (
-    concatStringsSep "\n" (flip mapAttrsToList cfg.settings (name: val: "${name}=${serialize val}"))
+    lib.concatStringsSep "\n" (lib.flip lib.mapAttrsToList cfg.settings (name: val: "${name}=${serialize val}"))
   );
 
-  mkDefaultAttrs = mapAttrs (n: v: mkDefault v);
+  mkDefaultAttrs = lib.mapAttrs (n: v: lib.mkDefault v);
 
 in
 {
   options.services.pdns-recursor = {
-    enable = mkEnableOption "PowerDNS Recursor, a recursive DNS server";
+    enable = lib.mkEnableOption "PowerDNS Recursor, a recursive DNS server";
 
-    dns.address = mkOption {
-      type = oneOrMore types.str;
+    dns.address = lib.mkOption {
+      type = oneOrMore lib.types.str;
       default = [
         "::"
         "0.0.0.0"
@@ -60,16 +57,16 @@ in
       '';
     };
 
-    dns.port = mkOption {
-      type = types.port;
+    dns.port = lib.mkOption {
+      type = lib.types.port;
       default = 53;
       description = ''
         Port number Recursor DNS server will bind to.
       '';
     };
 
-    dns.allowFrom = mkOption {
-      type = types.listOf types.str;
+    dns.allowFrom = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [
         "127.0.0.0/8"
         "10.0.0.0/8"
@@ -90,24 +87,24 @@ in
       '';
     };
 
-    api.address = mkOption {
-      type = types.str;
+    api.address = lib.mkOption {
+      type = lib.types.str;
       default = "0.0.0.0";
       description = ''
         IP address Recursor REST API server will bind to.
       '';
     };
 
-    api.port = mkOption {
-      type = types.port;
+    api.port = lib.mkOption {
+      type = lib.types.port;
       default = 8082;
       description = ''
         Port number Recursor REST API server will bind to.
       '';
     };
 
-    api.allowFrom = mkOption {
-      type = types.listOf types.str;
+    api.allowFrom = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [
         "127.0.0.1"
         "::1"
@@ -121,24 +118,24 @@ in
       '';
     };
 
-    exportHosts = mkOption {
-      type = types.bool;
+    exportHosts = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to export names and IP addresses defined in /etc/hosts.
       '';
     };
 
-    forwardZones = mkOption {
-      type = types.attrs;
+    forwardZones = lib.mkOption {
+      type = lib.types.attrs;
       default = { };
       description = ''
         DNS zones to be forwarded to other authoritative servers.
       '';
     };
 
-    forwardZonesRecurse = mkOption {
-      type = types.attrs;
+    forwardZonesRecurse = lib.mkOption {
+      type = lib.types.attrs;
       example = {
         eth = "[::1]:5353";
       };
@@ -148,8 +145,8 @@ in
       '';
     };
 
-    dnssecValidation = mkOption {
-      type = types.enum [
+    dnssecValidation = lib.mkOption {
+      type = lib.types.enum [
         "off"
         "process-no-validate"
         "process"
@@ -163,8 +160,8 @@ in
       '';
     };
 
-    serveRFC1918 = mkOption {
-      type = types.bool;
+    serveRFC1918 = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether to directly resolve the RFC1918 reverse-mapping domains:
@@ -175,10 +172,10 @@ in
       '';
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       type = configType;
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           loglevel = 8;
           log-common-errors = true;
@@ -193,8 +190,8 @@ in
       '';
     };
 
-    luaConfig = mkOption {
-      type = types.lines;
+    luaConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
         The content Lua configuration file for PowerDNS Recursor. See
@@ -203,7 +200,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     environment.etc."pdns-recursor".source = configDir;
 
@@ -216,8 +213,8 @@ in
       webserver-port = cfg.api.port;
       webserver-allow-from = cfg.api.allowFrom;
 
-      forward-zones = mapAttrsToList (zone: uri: "${zone}.=${uri}") cfg.forwardZones;
-      forward-zones-recurse = mapAttrsToList (zone: uri: "${zone}.=${uri}") cfg.forwardZonesRecurse;
+      forward-zones = lib.mapAttrsToList (zone: uri: "${zone}.=${uri}") cfg.forwardZones;
+      forward-zones-recurse = lib.mapAttrsToList (zone: uri: "${zone}.=${uri}") cfg.forwardZonesRecurse;
       export-etc-hosts = cfg.exportHosts;
       dnssec = cfg.dnssecValidation;
       serve-rfc1918 = cfg.serveRFC1918;
@@ -253,7 +250,7 @@ in
   };
 
   imports = [
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "services"
       "pdns-recursor"
       "extraConfig"
