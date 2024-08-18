From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] nixos/services.flatpak: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:18 +0000
Message-ID: <335603.patch.b7a963841c4c@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/b7a963841c4c7ffb03fc442d9e57ce41ccbe2d87
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/flatpak.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index b386bafcfe6f..da07f602b3a0 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -1,8 +1,5 @@
 # flatpak service.
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.flatpak;
 in {
@@ -14,15 +11,15 @@ in {
   ###### interface
   options = {
     services.flatpak = {
-      enable = mkEnableOption "flatpak";
+      enable = lib.mkEnableOption "flatpak";
 
-      package = mkPackageOption pkgs "flatpak" { };
+      package = lib.mkPackageOption pkgs "flatpak" { };
     };
   };
 
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions = [
       { assertion = (config.xdg.portal.enable == true);
