From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/53] nixos/services.lighttpd: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:41 +0000
Message-ID: <337799.patch.cd26325bda90@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/cd26325bda907759b52abd1b5796d5ae42c5fc20
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/lighttpd/default.nix | 62 +++++++++----------
 1 file changed, 29 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/web-servers/lighttpd/default.nix b/nixos/modules/services/web-servers/lighttpd/default.nix
index c79d32be2c46..9ca0891302ca 100644
--- a/nixos/modules/services/web-servers/lighttpd/default.nix
+++ b/nixos/modules/services/web-servers/lighttpd/default.nix
@@ -1,14 +1,10 @@
 # NixOS module for lighttpd web server
-
 {
   config,
   lib,
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.lighttpd;
@@ -69,10 +65,10 @@ let
   ];
 
   maybeModuleString =
-    moduleName: optionalString (elem moduleName cfg.enableModules) ''"${moduleName}"'';
+    moduleName: lib.optionalString (lib.elem moduleName cfg.enableModules) ''"${moduleName}"'';
 
-  modulesIncludeString = concatStringsSep ",\n" (
-    filter (x: x != "") (map maybeModuleString allKnownModules)
+  modulesIncludeString = lib.concatStringsSep ",\n" (
+    lib.filter (x: x != "") (map maybeModuleString allKnownModules)
   );
 
   configFile =
@@ -113,11 +109,11 @@ let
         static-file.exclude-extensions = ( ".fcgi", ".php", ".rb", "~", ".inc" )
         index-file.names = ( "index.html" )
 
-        ${optionalString cfg.mod_userdir ''
+        ${lib.optionalString cfg.mod_userdir ''
           userdir.path = "public_html"
         ''}
 
-        ${optionalString cfg.mod_status ''
+        ${lib.optionalString cfg.mod_status ''
           status.status-url = "/server-status"
           status.statistics-url = "/server-statistics"
           status.config-url = "/server-config"
@@ -134,43 +130,43 @@ in
 
     services.lighttpd = {
 
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Enable the lighttpd web server.
         '';
       };
 
-      package = mkPackageOption pkgs "lighttpd" { };
+      package = lib.mkPackageOption pkgs "lighttpd" { };
 
-      port = mkOption {
+      port = lib.mkOption {
         default = 80;
-        type = types.port;
+        type = lib.types.port;
         description = ''
           TCP port number for lighttpd to bind to.
         '';
       };
 
-      document-root = mkOption {
+      document-root = lib.mkOption {
         default = "/srv/www";
-        type = types.path;
+        type = lib.types.path;
         description = ''
           Document-root of the web server. Must be readable by the "lighttpd" user.
         '';
       };
 
-      mod_userdir = mkOption {
+      mod_userdir = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           If true, requests in the form /~user/page.html are rewritten to take
           the file public_html/page.html from the home directory of the user.
         '';
       };
 
-      enableModules = mkOption {
-        type = types.listOf types.str;
+      enableModules = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [
           "mod_cgi"
@@ -185,8 +181,8 @@ in
         '';
       };
 
-      enableUpstreamMimeTypes = mkOption {
-        type = types.bool;
+      enableUpstreamMimeTypes = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to include the list of mime types bundled with lighttpd
@@ -196,18 +192,18 @@ in
         '';
       };
 
-      mod_status = mkOption {
+      mod_status = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Show server status overview at /server-status, statistics at
           /server-statistics and list of loaded modules at /server-config.
         '';
       };
 
-      configText = mkOption {
+      configText = lib.mkOption {
         default = "";
-        type = types.lines;
+        type = lib.types.lines;
         example = "...verbatim config file contents...";
         description = ''
           Overridable config file contents to use for lighttpd. By default, use
@@ -215,9 +211,9 @@ in
         '';
       };
 
-      extraConfig = mkOption {
+      extraConfig = lib.mkOption {
         default = "";
-        type = types.lines;
+        type = lib.types.lines;
         description = ''
           These configuration lines will be appended to the generated lighttpd
           config file. Note that this mechanism does not work when the manual
@@ -229,11 +225,11 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions = [
       {
-        assertion = all (x: elem x allKnownModules) cfg.enableModules;
+        assertion = lib.all (x: lib.elem x allKnownModules) cfg.enableModules;
         message = ''
           One (or more) modules in services.lighttpd.enableModules are
           unrecognized.
@@ -245,9 +241,9 @@ in
       }
     ];
 
-    services.lighttpd.enableModules = mkMerge [
-      (mkIf cfg.mod_status [ "mod_status" ])
-      (mkIf cfg.mod_userdir [ "mod_userdir" ])
+    services.lighttpd.enableModules = lib.mkMerge [
+      (lib.mkIf cfg.mod_status [ "mod_status" ])
+      (lib.mkIf cfg.mod_userdir [ "mod_userdir" ])
       # always load mod_accesslog so that we can log to the journal
       [ "mod_accesslog" ]
     ];
