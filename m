From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/53] nixos/services.mighttpd2: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:45 +0000
Message-ID: <337799.patch.e1642ccdfaad@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/e1642ccdfaad63a9e8d35af5e4f5865e5419965d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/mighttpd2.nix        | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-servers/mighttpd2.nix b/nixos/modules/services/web-servers/mighttpd2.nix
index 3e2f61c170fa..c2b3dcc1b788 100644
--- a/nixos/modules/services/web-servers/mighttpd2.nix
+++ b/nixos/modules/services/web-servers/mighttpd2.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.mighttpd2;
   configFile = pkgs.writeText "mighty-config" cfg.config;
@@ -14,9 +11,9 @@ let
 in
 {
   options.services.mighttpd2 = {
-    enable = mkEnableOption "Mighttpd2 web server";
+    enable = lib.mkEnableOption "Mighttpd2 web server";
 
-    config = mkOption {
+    config = lib.mkOption {
       default = "";
       example = ''
         # Example configuration for Mighttpd 2
@@ -47,14 +44,14 @@ in
         Tls_Key_File: privkey.pem # should change this with an absolute path
         Service: 0 # 0 is HTTP only, 1 is HTTPS only, 2 is both
       '';
-      type = types.lines;
+      type = lib.types.lines;
       description = ''
         Verbatim config file to use
         (see https://kazu-yamamoto.github.io/mighttpd2/config.html)
       '';
     };
 
-    routing = mkOption {
+    routing = lib.mkOption {
       default = "";
       example = ''
         # Example routing for Mighttpd 2
@@ -81,16 +78,16 @@ in
 
         /                -> /export/www/
       '';
-      type = types.lines;
+      type = lib.types.lines;
       description = ''
         Verbatim routing file to use
         (see https://kazu-yamamoto.github.io/mighttpd2/config.html)
       '';
     };
 
-    cores = mkOption {
+    cores = lib.mkOption {
       default = null;
-      type = types.nullOr types.int;
+      type = lib.types.nullOr lib.types.int;
       description = ''
         How many cores to use.
         If null it will be determined automatically
@@ -99,7 +96,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.routing != "";
@@ -116,7 +113,7 @@ in
           ${pkgs.haskellPackages.mighttpd2}/bin/mighty \
             ${configFile} \
             ${routingFile} \
-            +RTS -N${optionalString (cfg.cores != null) "${cfg.cores}"}
+            +RTS -N${lib.optionalString (cfg.cores != null) "${cfg.cores}"}
         '';
         Type = "simple";
         User = "mighttpd2";
