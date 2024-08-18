From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] nixos/services.litestream: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:58 +0000
Message-ID: <335631.patch.6bf4d5160646@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/6bf4d5160646077aaa9180c3c7e8a039c066c746
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../network-filesystems/litestream/default.nix  | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/litestream/default.nix b/nixos/modules/services/network-filesystems/litestream/default.nix
index 87f07b0501be..f4b0281ebbe2 100644
--- a/nixos/modules/services/network-filesystems/litestream/default.nix
+++ b/nixos/modules/services/network-filesystems/litestream/default.nix
@@ -1,18 +1,15 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.litestream;
   settingsFormat = pkgs.formats.yaml {};
 in
 {
   options.services.litestream = {
-    enable = mkEnableOption "litestream";
+    enable = lib.mkEnableOption "litestream";
 
-    package = mkPackageOption pkgs "litestream" { };
+    package = lib.mkPackageOption pkgs "litestream" { };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       description = ''
         See the [documentation](https://litestream.io/reference/config/).
       '';
@@ -31,8 +28,8 @@ in
       };
     };
 
-    environmentFile = mkOption {
-      type = types.nullOr types.path;
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       example = "/run/secrets/litestream";
       description = ''
@@ -61,7 +58,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     environment.etc = {
       "litestream.yml" = {
@@ -74,7 +71,7 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "networking.target" ];
       serviceConfig = {
-        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         ExecStart = "${cfg.package}/bin/litestream replicate";
         Restart = "always";
         User = "litestream";
