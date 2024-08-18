From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] nixos/services.envoy: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:50 +0000
Message-ID: <335631.patch.a09250d8abed@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/a09250d8abedfa0e6af942802c0acaa4dcfbf9d5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/envoy.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
index b36c184fe8d5..876c05755936 100644
--- a/nixos/modules/services/networking/envoy.nix
+++ b/nixos/modules/services/networking/envoy.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.envoy;
   format = pkgs.formats.json { };
@@ -15,12 +12,12 @@ in
 
 {
   options.services.envoy = {
-    enable = mkEnableOption "Envoy reverse proxy";
+    enable = lib.mkEnableOption "Envoy reverse proxy";
 
-    package = mkPackageOption pkgs "envoy" { };
+    package = lib.mkPackageOption pkgs "envoy" { };
 
-    requireValidConfig = mkOption {
-      type = types.bool;
+    requireValidConfig = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether a failure during config validation at build time is fatal.
@@ -29,10 +26,10 @@ in
       '';
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       type = format.type;
       default = { };
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           admin = {
             access_log_path = "/dev/null";
@@ -56,7 +53,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     systemd.services.envoy = {
       description = "Envoy reverse proxy";
