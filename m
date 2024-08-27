From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/53] nixos/services.molly-brown: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:47 +0000
Message-ID: <337799.patch.479a9c5f8f9b@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/479a9c5f8f9be94a4534bc20be0bcfd39140dbf4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/molly-brown.nix      | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/web-servers/molly-brown.nix b/nixos/modules/services/web-servers/molly-brown.nix
index 153ace5a1aa4..f6e7be24da56 100644
--- a/nixos/modules/services/web-servers/molly-brown.nix
+++ b/nixos/modules/services/web-servers/molly-brown.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.molly-brown;
   settingsFormat = pkgs.formats.toml { };
@@ -16,20 +13,20 @@ in
 
   options.services.molly-brown = {
 
-    enable = mkEnableOption "Molly-Brown Gemini server";
+    enable = lib.mkEnableOption "Molly-Brown Gemini server";
 
-    port = mkOption {
+    port = lib.mkOption {
       default = 1965;
-      type = types.port;
+      type = lib.types.port;
       description = ''
         TCP port for molly-brown to bind to.
       '';
     };
 
-    hostName = mkOption {
-      type = types.str;
+    hostName = lib.mkOption {
+      type = lib.types.str;
       default = config.networking.hostName;
-      defaultText = literalExpression "config.networking.hostName";
+      defaultText = lib.literalExpression "config.networking.hostName";
       description = ''
         The hostname to respond to requests for. Requests for URLs with
         other hosts will result in a status 53 (PROXY REQUEST REFUSED)
@@ -37,8 +34,8 @@ in
       '';
     };
 
-    certPath = mkOption {
-      type = types.path;
+    certPath = lib.mkOption {
+      type = lib.types.path;
       example = "/var/lib/acme/example.com/cert.pem";
       description = ''
         Path to TLS certificate. An ACME certificate and key may be
@@ -53,19 +50,19 @@ in
       '';
     };
 
-    keyPath = mkOption {
-      type = types.path;
+    keyPath = lib.mkOption {
+      type = lib.types.path;
       example = "/var/lib/acme/example.com/key.pem";
       description = "Path to TLS key. See {option}`CertPath`.";
     };
 
-    docBase = mkOption {
-      type = types.path;
+    docBase = lib.mkOption {
+      type = lib.types.path;
       example = "/var/lib/molly-brown";
       description = "Base directory for Gemini content.";
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       inherit (settingsFormat) type;
       default = { };
       description = ''
@@ -77,7 +74,7 @@ in
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.molly-brown.settings =
       let
