From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] xdg-desktop-portal: use gcc14Stdenv
Date: Sun, 15 Dec 2024 04:12:18 +0000
Message-ID: <365295.patch.ea3c70b39af0@nixpkgs.nixlore.dev>
In-Reply-To: <365295@nixpkgs.nixlore.dev>
References: <365295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365295/commits/ea3c70b39af0fcdbb2354418829674e555a125f7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/xdg-desktop-portal-hyprland/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
index 4b1ce22677dd..3dcbf74dbddb 100644
--- a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  gcc14Stdenv,
   fetchFromGitHub,
   cmake,
   makeWrapper,
@@ -25,7 +25,7 @@
   wayland-protocols,
   wayland-scanner,
 }:
-stdenv.mkDerivation (finalAttrs: {
+gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-hyprland";
   version = "1.3.8";
 
