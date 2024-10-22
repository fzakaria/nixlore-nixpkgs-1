From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypridle: 0.1.2 -> 0.1.3
Date: Tue, 22 Oct 2024 02:07:53 +0000
Message-ID: <350388.patch.08378ef15a4a@nixpkgs.nixlore.dev>
In-Reply-To: <350388@nixpkgs.nixlore.dev>
References: <350388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350388/commits/08378ef15a4ab182701f96c0fee614b6f93189c6
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hyprwm/hypridle/compare/v0.1.2...v0.1.3
Changelog: https://github.com/hyprwm/hypridle/releases/tag/v0.1.3
---
 pkgs/by-name/hy/hypridle/package.nix | 34 ++++++++++++++++------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/hy/hypridle/package.nix b/pkgs/by-name/hy/hypridle/package.nix
index 9eea79c6b46a..9c7799fa9dc7 100644
--- a/pkgs/by-name/hy/hypridle/package.nix
+++ b/pkgs/by-name/hy/hypridle/package.nix
@@ -1,25 +1,27 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, cmake
-, wayland
-, wayland-protocols
-, wayland-scanner
-, hyprlang
-, sdbus-cpp
-, systemd
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  hyprutils,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  hyprlang,
+  sdbus-cpp,
+  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypridle";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hypridle";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7Ft5WZTMIjXOGgRCf31DZBwK6RK8xkeKlD5vFXz3gII=";
+    hash = "sha256-4EgQyprji92cmhGaQQsw6eN6cmEkQKs0+MeD7YLgHlg=";
   };
 
   nativeBuildInputs = [
@@ -30,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     hyprlang
+    hyprutils
     sdbus-cpp
     systemd
     wayland
@@ -42,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ iogamaster ];
     mainProgram = "hypridle";
-    platforms = [ "aarch64-linux" "x86_64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 })
