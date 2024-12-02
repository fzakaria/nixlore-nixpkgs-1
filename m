From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/53] nixos/services.nntp-proxy: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:44 +0000
Message-ID: <361256.patch.97c2053576c1@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/97c2053576c1e2d16420ad5cfc4fd20810a2aa25
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/nntp-proxy.nix        | 77 +++++++++----------
 1 file changed, 37 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/networking/nntp-proxy.nix b/nixos/modules/services/networking/nntp-proxy.nix
index 749500402111..f825c6d1360b 100644
--- a/nixos/modules/services/networking/nntp-proxy.nix
+++ b/nixos/modules/services/networking/nntp-proxy.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   inherit (pkgs) nntp-proxy;
@@ -42,11 +39,11 @@ let
       # prohibit users from posting
       prohibit_posting = ${configBool cfg.prohibitPosting};
       # Verbose levels: ERROR, WARNING, NOTICE, INFO, DEBUG
-      verbose = "${toUpper cfg.verbosity}";
+      verbose = "${lib.toUpper cfg.verbosity}";
       # Password is made with: 'mkpasswd -m sha-512 <password>'
       users = (${
-        concatStringsSep ",\n" (
-          mapAttrsToList (username: userConfig: ''
+        lib.concatStringsSep ",\n" (
+          lib.mapAttrsToList (username: userConfig: ''
             {
                 username = "${username}";
                 password = "${userConfig.passwordHash}";
@@ -67,10 +64,10 @@ in
   options = {
 
     services.nntp-proxy = {
-      enable = mkEnableOption "NNTP-Proxy";
+      enable = lib.mkEnableOption "NNTP-Proxy";
 
-      upstreamServer = mkOption {
-        type = types.str;
+      upstreamServer = lib.mkOption {
+        type = lib.types.str;
         default = "";
         example = "ssl-eu.astraweb.com";
         description = ''
@@ -78,40 +75,40 @@ in
         '';
       };
 
-      upstreamPort = mkOption {
-        type = types.port;
+      upstreamPort = lib.mkOption {
+        type = lib.types.port;
         default = 563;
         description = ''
           Upstream server port
         '';
       };
 
-      upstreamMaxConnections = mkOption {
-        type = types.int;
+      upstreamMaxConnections = lib.mkOption {
+        type = lib.types.int;
         default = 20;
         description = ''
           Upstream server maximum allowed concurrent connections
         '';
       };
 
-      upstreamUser = mkOption {
-        type = types.str;
+      upstreamUser = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           Upstream server username
         '';
       };
 
-      upstreamPassword = mkOption {
-        type = types.str;
+      upstreamPassword = lib.mkOption {
+        type = lib.types.str;
         default = "";
         description = ''
           Upstream server password
         '';
       };
 
-      listenAddress = mkOption {
-        type = types.str;
+      listenAddress = lib.mkOption {
+        type = lib.types.str;
         default = "127.0.0.1";
         example = "[::]";
         description = ''
@@ -119,16 +116,16 @@ in
         '';
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 5555;
         description = ''
           Proxy listen port
         '';
       };
 
-      sslKey = mkOption {
-        type = types.str;
+      sslKey = lib.mkOption {
+        type = lib.types.str;
         default = "key.pem";
         example = "/path/to/your/key.file";
         description = ''
@@ -136,8 +133,8 @@ in
         '';
       };
 
-      sslCert = mkOption {
-        type = types.str;
+      sslCert = lib.mkOption {
+        type = lib.types.str;
         default = "cert.pem";
         example = "/path/to/your/cert.file";
         description = ''
@@ -145,16 +142,16 @@ in
         '';
       };
 
-      prohibitPosting = mkOption {
-        type = types.bool;
+      prohibitPosting = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           Whether to prohibit posting to the upstream server
         '';
       };
 
-      verbosity = mkOption {
-        type = types.enum [
+      verbosity = lib.mkOption {
+        type = lib.types.enum [
           "error"
           "warning"
           "notice"
@@ -168,19 +165,19 @@ in
         '';
       };
 
-      users = mkOption {
-        type = types.attrsOf (
-          types.submodule {
+      users = lib.mkOption {
+        type = lib.types.attrsOf (
+          lib.types.submodule {
             options = {
-              username = mkOption {
-                type = types.str;
+              username = lib.mkOption {
+                type = lib.types.str;
                 description = ''
                   Username
                 '';
               };
 
-              passwordHash = mkOption {
-                type = types.str;
+              passwordHash = lib.mkOption {
+                type = lib.types.str;
                 example = "$6$GtzE7FrpE$wwuVgFYU.TZH4Rz.Snjxk9XGua89IeVwPQ/fEUD8eujr40q5Y021yhn0aNcsQ2Ifw.BLclyzvzgegopgKcneL0";
                 description = ''
                   SHA-512 password hash (can be generated by
@@ -188,8 +185,8 @@ in
                 '';
               };
 
-              maxConnections = mkOption {
-                type = types.int;
+              maxConnections = lib.mkOption {
+                type = lib.types.int;
                 default = 1;
                 description = ''
                   Maximum number of concurrent connections to the proxy for this user
@@ -203,7 +200,7 @@ in
         '';
 
         default = { };
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             "user1" = {
               passwordHash = "$6$1l0t5Kn2Dk$appzivc./9l/kjq57eg5UCsBKlcfyCr0zNWYNerKoPsI1d7eAwiT0SVsOVx/CTgaBNT/u4fi2vN.iGlPfv1ek0";
@@ -222,7 +219,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     users.users.nntp-proxy = {
       isSystemUser = true;
