From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/53] nixos/services.nginx: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:49 +0000
Message-ID: <337799.patch.52cc8dafc673@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/52cc8dafc673e64c6452d2359af86bc1bd4cfc88
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-servers/nginx/location-options.nix    | 60 +++++++++----------
 1 file changed, 28 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
index da55dc92f596..69b32d9065a7 100644
--- a/nixos/modules/services/web-servers/nginx/location-options.nix
+++ b/nixos/modules/services/web-servers/nginx/location-options.nix
@@ -2,17 +2,13 @@
 # main server configuration, and for the virtual hosts.  (The latter
 # has additional options that affect the web server as a whole, like
 # the user/group to run under.)
-
 { lib, config }:
-
-with lib;
-
 {
   options = {
-    basicAuth = mkOption {
-      type = types.attrsOf types.str;
+    basicAuth = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
       default = {};
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           user = "password";
         };
@@ -25,8 +21,8 @@ with lib;
       '';
     };
 
-    basicAuthFile = mkOption {
-      type = types.nullOr types.path;
+    basicAuthFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       description = ''
         Basic Auth password file for a vhost.
@@ -34,8 +30,8 @@ with lib;
       '';
     };
 
-    proxyPass = mkOption {
-      type = types.nullOr types.str;
+    proxyPass = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       example = "http://www.example.org/";
       description = ''
@@ -44,8 +40,8 @@ with lib;
       '';
     };
 
-    proxyWebsockets = mkOption {
-      type = types.bool;
+    proxyWebsockets = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       example = true;
       description = ''
@@ -53,8 +49,8 @@ with lib;
       '';
     };
 
-    index = mkOption {
-      type = types.nullOr types.str;
+    index = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       example = "index.php index.html";
       description = ''
@@ -62,8 +58,8 @@ with lib;
       '';
     };
 
-    tryFiles = mkOption {
-      type = types.nullOr types.str;
+    tryFiles = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       example = "$uri =404";
       description = ''
@@ -71,8 +67,8 @@ with lib;
       '';
     };
 
-    root = mkOption {
-      type = types.nullOr types.path;
+    root = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       example = "/your/root/directory";
       description = ''
@@ -80,8 +76,8 @@ with lib;
       '';
     };
 
-    alias = mkOption {
-      type = types.nullOr types.path;
+    alias = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       example = "/your/alias/directory";
       description = ''
@@ -89,8 +85,8 @@ with lib;
       '';
     };
 
-    return = mkOption {
-      type = with types; nullOr (oneOf [ str int ]);
+    return = lib.mkOption {
+      type = with lib.types; nullOr (oneOf [ str int ]);
       default = null;
       example = "301 http://example.com$request_uri";
       description = ''
@@ -98,8 +94,8 @@ with lib;
       '';
     };
 
-    fastcgiParams = mkOption {
-      type = types.attrsOf (types.either types.str types.path);
+    fastcgiParams = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.either lib.types.str lib.types.path);
       default = {};
       description = ''
         FastCGI parameters to override.  Unlike in the Nginx
@@ -108,16 +104,16 @@ with lib;
       '';
     };
 
-    extraConfig = mkOption {
-      type = types.lines;
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
       default = "";
       description = ''
         These lines go to the end of the location verbatim.
       '';
     };
 
-    priority = mkOption {
-      type = types.int;
+    priority = lib.mkOption {
+      type = lib.types.int;
       default = 1000;
       description = ''
         Order of this location block in relation to the others in the vhost.
@@ -126,10 +122,10 @@ with lib;
       '';
     };
 
-    recommendedProxySettings = mkOption {
-      type = types.bool;
+    recommendedProxySettings = lib.mkOption {
+      type = lib.types.bool;
       default = config.services.nginx.recommendedProxySettings;
-      defaultText = literalExpression "config.services.nginx.recommendedProxySettings";
+      defaultText = lib.literalExpression "config.services.nginx.recommendedProxySettings";
       description = ''
         Enable recommended proxy settings.
       '';
