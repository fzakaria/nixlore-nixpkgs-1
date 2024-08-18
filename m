From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] nixos/services.clatd: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:33 +0000
Message-ID: <335631.patch.a3c69c111e63@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/a3c69c111e63c4694d5ada25b8ce93517265a8d5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/clatd.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/clatd.nix b/nixos/modules/services/networking/clatd.nix
index de6cde4e979c..09f7fdfb6e9e 100644
--- a/nixos/modules/services/networking/clatd.nix
+++ b/nixos/modules/services/networking/clatd.nix
@@ -1,6 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 let
   cfg = config.services.clatd;
 
@@ -11,16 +9,16 @@ in
 {
   options = {
     services.clatd = {
-      enable = mkEnableOption "clatd";
+      enable = lib.mkEnableOption "clatd";
 
-      package = mkPackageOption pkgs "clatd" { };
+      package = lib.mkPackageOption pkgs "clatd" { };
 
-      settings = mkOption {
-        type = types.submodule ({ name, ... }: {
+      settings = lib.mkOption {
+        type = lib.types.submodule ({ name, ... }: {
           freeformType = settingsFormat.type;
         });
         default = { };
-        example = literalExpression ''
+        example = lib.literalExpression ''
           {
             plat-prefix = "64:ff9b::/96";
           }
@@ -32,7 +30,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.clatd = {
       description = "464XLAT CLAT daemon";
       documentation = [ "man:clatd(8)" ];
