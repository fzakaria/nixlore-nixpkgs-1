From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] Remove with lib; statement
Date: Thu, 01 Feb 2024 22:52:08 +0000
Message-ID: <285660.patch.d4a8dd84ba6d@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/d4a8dd84ba6d3272b8df097437cb87419a1d00e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xppen.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
index ba41242d0a01..8028e67b25f8 100644
--- a/nixos/modules/programs/xppen.nix
+++ b/nixos/modules/programs/xppen.nix
@@ -1,16 +1,16 @@
 { config, lib, pkgs, ... }:
 
-with lib; let
+let
   cfg = config.programs.xppen;
 in
 
 {
   options.programs.xppen = {
-    enable = mkEnableOption "XPPen PenTablet application";
-    package = mkPackageOption pkgs "xppen" { };
+    enable = lib.mkEnableOption "XPPen PenTablet application";
+    package = lib.mkPackageOption pkgs "xppen" { };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     hardware.uinput.enable = true;
 
     environment.systemPackages = [ cfg.package ];
