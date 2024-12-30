From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/50] nixos/services.fractalart: remove `with lib;`
Date: Mon, 30 Dec 2024 15:16:00 +0000
Message-ID: <369419.patch.620887f332ad@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419/commits/620887f332ad2860af0eb32066cd617f575c1df6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/fractalart.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/x11/fractalart.nix b/nixos/modules/services/x11/fractalart.nix
index 9ec64abc9049..1f6f7d9eaccb 100644
--- a/nixos/modules/services/x11/fractalart.nix
+++ b/nixos/modules/services/x11/fractalart.nix
@@ -4,39 +4,38 @@
   pkgs,
   ...
 }:
-with lib;
 let
   cfg = config.services.fractalart;
 in
 {
   options.services.fractalart = {
-    enable = mkOption {
-      type = types.bool;
+    enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       example = true;
       description = "Enable FractalArt for generating colorful wallpapers on login";
     };
 
-    width = mkOption {
-      type = types.nullOr types.int;
+    width = lib.mkOption {
+      type = lib.types.nullOr lib.types.int;
       default = null;
       example = 1920;
       description = "Screen width";
     };
 
-    height = mkOption {
-      type = types.nullOr types.int;
+    height = lib.mkOption {
+      type = lib.types.nullOr lib.types.int;
       default = null;
       example = 1080;
       description = "Screen height";
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ pkgs.haskellPackages.FractalArt ];
     services.xserver.displayManager.sessionCommands =
       "${pkgs.haskellPackages.FractalArt}/bin/FractalArt --no-bg -f .background-image"
-      + optionalString (cfg.width != null) " -w ${toString cfg.width}"
-      + optionalString (cfg.height != null) " -h ${toString cfg.height}";
+      + lib.optionalString (cfg.width != null) " -w ${toString cfg.width}"
+      + lib.optionalString (cfg.height != null) " -h ${toString cfg.height}";
   };
 }
