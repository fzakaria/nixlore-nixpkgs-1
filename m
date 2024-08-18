From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] nixos/services.zrepl: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:33 +0000
Message-ID: <335631.patch.561d58c49c8b@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/561d58c49c8ba1a466382020e435db39b0b27497
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/zrepl.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/backup/zrepl.nix b/nixos/modules/services/backup/zrepl.nix
index a0e9a0da7e49..d46823adbadb 100644
--- a/nixos/modules/services/backup/zrepl.nix
+++ b/nixos/modules/services/backup/zrepl.nix
@@ -1,27 +1,25 @@
 { config, pkgs, lib, ... }:
-
-with lib;
 let
   cfg = config.services.zrepl;
   format = pkgs.formats.yaml { };
   configFile = format.generate "zrepl.yml" cfg.settings;
 in
 {
-  meta.maintainers = with maintainers; [ cole-h ];
+  meta.maintainers = with lib.maintainers; [ cole-h ];
 
   options = {
     services.zrepl = {
-      enable = mkEnableOption "zrepl";
+      enable = lib.mkEnableOption "zrepl";
 
-      package = mkPackageOption pkgs "zrepl" { };
+      package = lib.mkPackageOption pkgs "zrepl" { };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         default = { };
         description = ''
           Configuration for zrepl. See <https://zrepl.github.io/configuration.html>
           for more information.
         '';
-        type = types.submodule {
+        type = lib.types.submodule {
           freeformType = format.type;
         };
       };
@@ -30,7 +28,7 @@ in
 
   ### Implementation ###
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
     # zrepl looks for its config in this location by default. This
