From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/48] nixos/services.v2ray: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:28 +0000
Message-ID: <361257.patch.12cb5fe5e806@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/12cb5fe5e80651542ecf6af81d236e91ae8c74c5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/v2ray.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/v2ray.nix b/nixos/modules/services/networking/v2ray.nix
index 5a6386ac57c8..9a51b78a013c 100644
--- a/nixos/modules/services/networking/v2ray.nix
+++ b/nixos/modules/services/networking/v2ray.nix
@@ -1,15 +1,12 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   json = pkgs.formats.json { };
 in {
   options = {
 
     services.v2ray = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to run v2ray server.
@@ -18,10 +15,10 @@ in {
         '';
       };
 
-      package = mkPackageOption pkgs "v2ray" { };
+      package = lib.mkPackageOption pkgs "v2ray" { };
 
-      configFile = mkOption {
-        type = types.nullOr types.str;
+      configFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "/etc/v2ray/config.json";
         description = ''
@@ -33,8 +30,8 @@ in {
         '';
       };
 
-      config = mkOption {
-        type = types.nullOr json.type;
+      config = lib.mkOption {
+        type = lib.types.nullOr json.type;
         default = null;
         example = {
           inbounds = [{
@@ -70,7 +67,7 @@ in {
         '';
       };
 
-  in mkIf cfg.enable {
+  in lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = (cfg.configFile == null) != (cfg.config == null);
