From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/56] nixos/services.xinetd: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:57 +0000
Message-ID: <337780.patch.34669b419ecc@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/34669b419ecc25cc9ef5dff684a7ba1a8d35e4b5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xinetd.nix | 43 +++++++++-----------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/networking/xinetd.nix b/nixos/modules/services/networking/xinetd.nix
index f5d4cbeffabb..a8773a120332 100644
--- a/nixos/modules/services/networking/xinetd.nix
+++ b/nixos/modules/services/networking/xinetd.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.xinetd;
@@ -20,21 +17,21 @@ let
       ${cfg.extraDefaults}
     }
 
-    ${concatMapStrings makeService cfg.services}
+    ${lib.concatMapStrings makeService cfg.services}
   '';
 
   makeService = srv: ''
     service ${srv.name}
     {
       protocol    = ${srv.protocol}
-      ${optionalString srv.unlisted "type        = UNLISTED"}
-      ${optionalString (srv.flags != "") "flags = ${srv.flags}"}
+      ${lib.optionalString srv.unlisted "type        = UNLISTED"}
+      ${lib.optionalString (srv.flags != "") "flags = ${srv.flags}"}
       socket_type = ${if srv.protocol == "udp" then "dgram" else "stream"}
-      ${optionalString (srv.port != 0) "port        = ${toString srv.port}"}
+      ${lib.optionalString (srv.port != 0) "port        = ${toString srv.port}"}
       wait        = ${if srv.protocol == "udp" then "yes" else "no"}
       user        = ${srv.user}
       server      = ${srv.server}
-      ${optionalString (srv.serverArgs != "") "server_args = ${srv.serverArgs}"}
+      ${lib.optionalString (srv.serverArgs != "") "server_args = ${srv.serverArgs}"}
       ${srv.extraConfig}
     }
   '';
@@ -47,72 +44,72 @@ in
 
   options = {
 
-    services.xinetd.enable = mkEnableOption "the xinetd super-server daemon";
+    services.xinetd.enable = lib.mkEnableOption "the xinetd super-server daemon";
 
-    services.xinetd.extraDefaults = mkOption {
+    services.xinetd.extraDefaults = lib.mkOption {
       default = "";
-      type = types.lines;
+      type = lib.types.lines;
       description = ''
         Additional configuration lines added to the default section of xinetd's configuration.
       '';
     };
 
-    services.xinetd.services = mkOption {
+    services.xinetd.services = lib.mkOption {
       default = [ ];
       description = ''
         A list of services provided by xinetd.
       '';
 
       type =
-        with types;
+        with lib.types;
         listOf (submodule ({
 
           options = {
 
-            name = mkOption {
+            name = lib.mkOption {
               type = types.str;
               example = "login";
               description = "Name of the service.";
             };
 
-            protocol = mkOption {
+            protocol = lib.mkOption {
               type = types.str;
               default = "tcp";
               description = "Protocol of the service.  Usually `tcp` or `udp`.";
             };
 
-            port = mkOption {
+            port = lib.mkOption {
               type = types.port;
               default = 0;
               example = 123;
               description = "Port number of the service.";
             };
 
-            user = mkOption {
+            user = lib.mkOption {
               type = types.str;
               default = "nobody";
               description = "User account for the service";
             };
 
-            server = mkOption {
+            server = lib.mkOption {
               type = types.str;
               example = "/foo/bin/ftpd";
               description = "Path of the program that implements the service.";
             };
 
-            serverArgs = mkOption {
+            serverArgs = lib.mkOption {
               type = types.separatedString " ";
               default = "";
               description = "Command-line arguments for the server program.";
             };
 
-            flags = mkOption {
+            flags = lib.mkOption {
               type = types.str;
               default = "";
               description = "";
             };
 
-            unlisted = mkOption {
+            unlisted = lib.mkOption {
               type = types.bool;
               default = false;
               description = ''
@@ -122,7 +119,7 @@ in
               '';
             };
 
-            extraConfig = mkOption {
+            extraConfig = lib.mkOption {
               type = types.lines;
               default = "";
               description = "Extra configuration-lines added to the section of the service.";
@@ -138,7 +135,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.xinetd = {
       description = "xinetd server";
       after = [ "network.target" ];
