From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-hyprland: add debug flag
Date: Tue, 28 Jan 2025 19:15:34 +0000
Message-ID: <377613.patch.bb0173418cb9@nixpkgs.nixlore.dev>
In-Reply-To: <377613@nixpkgs.nixlore.dev>
References: <377613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377613/commits/bb0173418cb92402aa30f19c796974dd51e1afdc
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/xdg-desktop-portal-hyprland/default.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
index 75d3e1d6ef9c..23cb13795695 100644
--- a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
@@ -24,6 +24,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
+  debug ? false,
 }:
 gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-hyprland";
@@ -65,6 +66,10 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
   ];
 
+  cmakeBuildType = if debug then "Debug" else "RelWithDebInfo";
+
+  dontStrip = debug;
+
   dontWrapQtApps = true;
 
   postInstall = ''
