From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/53] nixos/services.nix-serve: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:40 +0000
Message-ID: <361256.patch.92e7adcc8d0a@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/92e7adcc8d0ad16972ca6c301ea9f31994b92132
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/nix-serve.nix | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
index 22a4db19bdee..089479bd7e5c 100644
--- a/nixos/modules/services/networking/nix-serve.nix
+++ b/nixos/modules/services/networking/nix-serve.nix
@@ -4,43 +4,40 @@
   lib,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.nix-serve;
 in
 {
   options = {
     services.nix-serve = {
-      enable = mkEnableOption "nix-serve, the standalone Nix binary cache server";
+      enable = lib.mkEnableOption "nix-serve, the standalone Nix binary cache server";
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 5000;
         description = ''
           Port number where nix-serve will listen on.
         '';
       };
 
-      bindAddress = mkOption {
-        type = types.str;
+      bindAddress = lib.mkOption {
+        type = lib.types.str;
         default = "0.0.0.0";
         description = ''
           IP address where nix-serve will bind its listening socket.
         '';
       };
 
-      package = mkPackageOption pkgs "nix-serve" { };
+      package = lib.mkPackageOption pkgs "nix-serve" { };
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Open ports in the firewall for nix-serve.";
       };
 
-      secretKeyFile = mkOption {
-        type = types.nullOr types.str;
+      secretKeyFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           The path to the file used for signing derivation data.
@@ -54,8 +51,8 @@ in
         '';
       };
 
-      extraParams = mkOption {
-        type = types.separatedString " ";
+      extraParams = lib.mkOption {
+        type = lib.types.separatedString " ";
         default = "";
         description = ''
           Extra command line parameters for nix-serve.
@@ -64,7 +61,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     nix.settings = lib.optionalAttrs (lib.versionAtLeast config.nix.package.version "2.4") {
       extra-allowed-users = [ "nix-serve" ];
     };
@@ -99,7 +96,7 @@ in
       };
     };
 
-    networking.firewall = mkIf cfg.openFirewall {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
     };
   };
