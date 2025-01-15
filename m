From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/flatpak: format with nixfmt
Date: Wed, 15 Jan 2025 00:06:58 +0000
Message-ID: <373891.patch.04cb1b16548f@nixpkgs.nixlore.dev>
In-Reply-To: <373891@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891/commits/04cb1b16548f1424e09a259635ac931e998c0ea7
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/flatpak.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index 766c252dbc4e..5756738c9fda 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -1,8 +1,16 @@
 # flatpak service.
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
 let
   cfg = config.services.flatpak;
-in {
+in
+
+{
   meta = {
     doc = ./flatpak.md;
     maintainers = pkgs.flatpak.meta.maintainers;
@@ -17,12 +25,12 @@ in {
     };
   };
 
-
   ###### implementation
   config = lib.mkIf cfg.enable {
 
     assertions = [
-      { assertion = (config.xdg.portal.enable == true);
+      {
+        assertion = (config.xdg.portal.enable == true);
         message = "To use Flatpak you must enable XDG Desktop Portals with xdg.portal.enable.";
       }
     ];
