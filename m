From: "Joscha Loos" <j.loos@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/qtile: qtile.packge option ignored, set default package to qtile instead of qtile-unwrapped
Date: Sat, 08 Feb 2025 14:13:06 +0000
Message-ID: <380376.patch.45899727eaae@nixpkgs.nixlore.dev>
In-Reply-To: <380376@nixpkgs.nixlore.dev>
References: <380376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380376/commits/45899727eaae0007e027a49ef57891ceff174bdc
X-GitHub-Login: jooooscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/qtile.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 4603ca3fb50f..8da5deb4f10b 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -14,7 +14,7 @@ in
   options.services.xserver.windowManager.qtile = {
     enable = mkEnableOption "qtile";
 
-    package = mkPackageOption pkgs "qtile-unwrapped" { };
+    package = mkPackageOption pkgs "qtile" { };
 
     configFile = mkOption {
       type = with types; nullOr path;
@@ -54,7 +54,7 @@ in
 
   config = mkIf cfg.enable {
     services = {
-      xserver.windowManager.qtile.finalPackage = pkgs.python3.pkgs.qtile.override { extraPackages = cfg.extraPackages pkgs.python3.pkgs; };
+      xserver.windowManager.qtile.finalPackage = cfg.package.override { extraPackages = cfg.extraPackages pkgs.python3.pkgs; };
       displayManager.sessionPackages = [ cfg.finalPackage ];
     };
 
