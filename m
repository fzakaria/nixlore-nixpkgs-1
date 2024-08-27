From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/53] nixos/services.trafficserver: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:55 +0000
Message-ID: <337799.patch.610d71f10ef9@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/610d71f10ef92e0e51de0776f5df090205bd5ebd
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-servers/trafficserver/default.nix     | 91 +++++++++----------
 1 file changed, 44 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/services/web-servers/trafficserver/default.nix b/nixos/modules/services/web-servers/trafficserver/default.nix
index f6a98b1ebe2f..7c15197b1f29 100644
--- a/nixos/modules/services/web-servers/trafficserver/default.nix
+++ b/nixos/modules/services/web-servers/trafficserver/default.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.trafficserver;
   user = config.users.users.trafficserver.name;
@@ -30,24 +27,24 @@ let
 
   mkRecordLines =
     path: value:
-    if isAttrs value then
+    if lib.isAttrs value then
       lib.mapAttrsToList (n: v: mkRecordLines (path ++ [ n ]) v) value
-    else if isInt value then
-      "CONFIG ${concatStringsSep "." path} INT ${toString value}"
-    else if isFloat value then
-      "CONFIG ${concatStringsSep "." path} FLOAT ${toString value}"
+    else if lib.isInt value then
+      "CONFIG ${lib.concatStringsSep "." path} INT ${toString value}"
+    else if lib.isFloat value then
+      "CONFIG ${lib.concatStringsSep "." path} FLOAT ${toString value}"
     else
-      "CONFIG ${concatStringsSep "." path} STRING ${toString value}";
+      "CONFIG ${lib.concatStringsSep "." path} STRING ${toString value}";
 
-  mkRecordsConfig = cfg: concatStringsSep "\n" (flatten (mkRecordLines [ ] cfg));
-  mkPluginConfig = cfg: concatStringsSep "\n" (map (p: "${p.path} ${p.arg}") cfg);
+  mkRecordsConfig = cfg: lib.concatStringsSep "\n" (lib.flatten (mkRecordLines [ ] cfg));
+  mkPluginConfig = cfg: lib.concatStringsSep "\n" (map (p: "${p.path} ${p.arg}") cfg);
 in
 {
   options.services.trafficserver = {
-    enable = mkEnableOption "Apache Traffic Server";
+    enable = lib.mkEnableOption "Apache Traffic Server";
 
-    cache = mkOption {
-      type = types.lines;
+    cache = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       example = "dest_domain=example.com suffix=js action=never-cache";
       description = ''
@@ -58,8 +55,8 @@ in
       '';
     };
 
-    hosting = mkOption {
-      type = types.lines;
+    hosting = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       example = "domain=example.com volume=1";
       description = ''
@@ -70,11 +67,11 @@ in
       '';
     };
 
-    ipAllow = mkOption {
-      type = types.nullOr yaml.type;
+    ipAllow = lib.mkOption {
+      type = lib.types.nullOr yaml.type;
       default = lib.importJSON ./ip_allow.json;
-      defaultText = literalMD "upstream defaults";
-      example = literalExpression ''
+      defaultText = lib.literalMD "upstream defaults";
+      example = lib.literalExpression ''
         {
           ip_allow = [{
             apply = "in";
@@ -93,10 +90,10 @@ in
       '';
     };
 
-    logging = mkOption {
-      type = types.nullOr yaml.type;
+    logging = lib.mkOption {
+      type = lib.types.nullOr yaml.type;
       default = lib.importJSON ./logging.json;
-      defaultText = literalMD "upstream defaults";
+      defaultText = lib.literalMD "upstream defaults";
       example = { };
       description = ''
         Configure logs.
@@ -106,8 +103,8 @@ in
       '';
     };
 
-    parent = mkOption {
-      type = types.lines;
+    parent = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       example = ''
         dest_domain=. method=get parent="p1.example:8080; p2.example:8080" round_robin=true
@@ -120,7 +117,7 @@ in
       '';
     };
 
-    plugins = mkOption {
+    plugins = lib.mkOption {
       default = [ ];
 
       description = ''
@@ -132,9 +129,9 @@ in
       '';
 
       type =
-        with types;
+        with lib.types;
         listOf (submodule {
-          options.path = mkOption {
+          options.path = lib.mkOption {
             type = str;
             example = "xdebug.so";
             description = ''
@@ -142,7 +139,7 @@ in
               the plugin directory.
             '';
           };
-          options.arg = mkOption {
+          options.arg = lib.mkOption {
             type = str;
             default = "";
             example = "--header=ATS-My-Debug";
@@ -151,9 +148,9 @@ in
         });
     };
 
-    records = mkOption {
+    records = lib.mkOption {
       type =
-        with types;
+        with lib.types;
         let
           valueType =
             (attrsOf (oneOf [
@@ -179,8 +176,8 @@ in
       '';
     };
 
-    remap = mkOption {
-      type = types.lines;
+    remap = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       example = "map http://from.example http://origin.example";
       description = ''
@@ -191,8 +188,8 @@ in
       '';
     };
 
-    splitDns = mkOption {
-      type = types.lines;
+    splitDns = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       example = ''
         dest_domain=internal.corp.example named="255.255.255.255:212 255.255.255.254" def_domain=corp.example search_list="corp.example corp1.example"
@@ -207,8 +204,8 @@ in
       '';
     };
 
-    sslMulticert = mkOption {
-      type = types.lines;
+    sslMulticert = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       example = "dest_ip=* ssl_cert_name=default.pem";
       description = ''
@@ -219,10 +216,10 @@ in
       '';
     };
 
-    sni = mkOption {
-      type = types.nullOr yaml.type;
+    sni = lib.mkOption {
+      type = lib.types.nullOr yaml.type;
       default = null;
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           sni = [{
             fqdn = "no-http2.example.com";
@@ -239,8 +236,8 @@ in
       '';
     };
 
-    storage = mkOption {
-      type = types.lines;
+    storage = lib.mkOption {
+      type = lib.types.lines;
       default = "/var/cache/trafficserver 256M";
       example = "/dev/disk/by-id/XXXXX volume=1";
       description = ''
@@ -251,8 +248,8 @@ in
       '';
     };
 
-    strategies = mkOption {
-      type = types.nullOr yaml.type;
+    strategies = lib.mkOption {
+      type = lib.types.nullOr yaml.type;
       default = null;
       description = ''
         Specify the next hop proxies used in an cache hierarchy and the
@@ -263,8 +260,8 @@ in
       '';
     };
 
-    volume = mkOption {
-      type = types.nullOr yaml.type;
+    volume = lib.mkOption {
+      type = lib.types.nullOr yaml.type;
       default = "";
       example = "volume=1 scheme=http size=20%";
       description = ''
@@ -277,7 +274,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.etc =
       {
         "trafficserver/cache.config".text = cfg.cache;
