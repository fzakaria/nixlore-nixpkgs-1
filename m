From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/hyprland: disable wlr-portal for Hyprland
Date: Mon, 19 Aug 2024 05:14:27 +0000
Message-ID: <335732.patch.8d03ed320209@nixpkgs.nixlore.dev>
In-Reply-To: <335732@nixpkgs.nixlore.dev>
References: <335732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335732/commits/8d03ed320209befdc4cca2d1f336f64ba98adddb
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit:
- Adds wlr-portal override of wayland-session module (enabled by default)
- Disable it for hyprland module

(cherry picked from commit 0b0b7cefcce7f67bd56e2903be34db579b22528a)
---
 nixos/modules/programs/wayland/hyprland.nix        | 1 +
 nixos/modules/programs/wayland/wayland-session.nix | 9 +++++++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index f5ca741f9432..1d6fe4f102cd 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -70,6 +70,7 @@ in
     (import ./wayland-session.nix {
       inherit lib pkgs;
       xwayland = cfg.xwayland.enable;
+      wlr-portal = false; # Hyprland has its own portal, wlr is not needed
     })
   ]);
 
diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
index e9c12da156ab..094af8388c72 100644
--- a/nixos/modules/programs/wayland/wayland-session.nix
+++ b/nixos/modules/programs/wayland/wayland-session.nix
@@ -1,4 +1,9 @@
-{ lib, pkgs, xwayland ? true }:
+{
+  lib,
+  pkgs,
+  xwayland ? true,
+  wlr-portal ? true,
+}:
 
 {
   security = {
@@ -14,5 +19,5 @@
     xwayland.enable = lib.mkDefault xwayland;
   };
 
-  xdg.portal.wlr.enable = lib.mkDefault true;
+  xdg.portal.wlr.enable = wlr-portal;
 }
