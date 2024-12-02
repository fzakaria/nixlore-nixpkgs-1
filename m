From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/53] nixos/services.peroxide: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:57 +0000
Message-ID: <361256.patch.6fa51082c7a7@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/6fa51082c7a7d1846006788550fc355b051b807d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/peroxide.nix  | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
index 101a5fdffeef..c5d9643f7b18 100644
--- a/nixos/modules/services/networking/peroxide.nix
+++ b/nixos/modules/services/networking/peroxide.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.peroxide;
   settingsFormat = pkgs.formats.yaml { };
@@ -14,15 +11,15 @@ let
 in
 {
   options.services.peroxide = {
-    enable = mkEnableOption "peroxide";
+    enable = lib.mkEnableOption "peroxide";
 
-    package = mkPackageOption pkgs "peroxide" {
+    package = lib.mkPackageOption pkgs "peroxide" {
       default = [ "peroxide" ];
     };
 
-    logLevel = mkOption {
+    logLevel = lib.mkOption {
       # https://github.com/sirupsen/logrus#level-logging
-      type = types.enum [
+      type = lib.types.enum [
         "Panic"
         "Fatal"
         "Error"
@@ -36,25 +33,25 @@ in
       description = "Only log messages of this priority or higher.";
     };
 
-    settings = mkOption {
-      type = types.submodule {
+    settings = lib.mkOption {
+      type = lib.types.submodule {
         freeformType = settingsFormat.type;
 
         options = {
-          UserPortImap = mkOption {
-            type = types.port;
+          UserPortImap = lib.mkOption {
+            type = lib.types.port;
             default = 1143;
             description = "The port on which to listen for IMAP connections.";
           };
 
-          UserPortSmtp = mkOption {
-            type = types.port;
+          UserPortSmtp = lib.mkOption {
+            type = lib.types.port;
             default = 1025;
             description = "The port on which to listen for SMTP connections.";
           };
 
-          ServerAddress = mkOption {
-            type = types.str;
+          ServerAddress = lib.mkOption {
+            type = lib.types.str;
             default = "[::0]";
             example = "localhost";
             description = "The address on which to listen for connections.";
@@ -70,14 +67,14 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.peroxide.settings = {
       # peroxide deletes the cache directory on startup, which requires write
       # permission on the parent directory, so we can't use
       # /var/cache/peroxide
       CacheDir = "/var/cache/peroxide/cache";
-      X509Key = mkDefault "/var/lib/${stateDir}/key.pem";
-      X509Cert = mkDefault "/var/lib/${stateDir}/cert.pem";
+      X509Key = lib.mkDefault "/var/lib/${stateDir}/key.pem";
+      X509Cert = lib.mkDefault "/var/lib/${stateDir}/cert.pem";
       CookieJar = "/var/lib/${stateDir}/cookies.json";
       CredentialsStore = "/var/lib/${stateDir}/credentials.json";
     };
@@ -143,7 +140,7 @@ in
     environment.systemPackages = [ cfg.package ];
   };
 
-  meta.maintainers = with maintainers; [
+  meta.maintainers = with lib.maintainers; [
     aanderse
     aidalgol
   ];
