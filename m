From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/56] nixos/services.xray: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:59 +0000
Message-ID: <337780.patch.31b5009519eb@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/31b5009519eb87763adf3f5f7563eee72d254486
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 40a154d8d030..281d5f926992 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -1,13 +1,10 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 {
   options = {
 
     services.xray = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to run xray server.
@@ -16,10 +13,10 @@ with lib;
         '';
       };
 
-      package = mkPackageOption pkgs "xray" { };
+      package = lib.mkPackageOption pkgs "xray" { };
 
-      settingsFile = mkOption {
-        type = types.nullOr types.path;
+      settingsFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/etc/xray/config.json";
         description = ''
@@ -31,8 +28,8 @@ with lib;
         '';
       };
 
-      settings = mkOption {
-        type = types.nullOr (types.attrsOf types.unspecified);
+      settings = lib.mkOption {
+        type = lib.types.nullOr (lib.types.attrsOf lib.types.unspecified);
         default = null;
         example = {
           inbounds = [{
@@ -68,7 +65,7 @@ with lib;
         '';
       };
 
-  in mkIf cfg.enable {
+  in lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = (cfg.settingsFile == null) != (cfg.settings == null);
