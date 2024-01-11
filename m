From: "Soap" <138148184+RCSoap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Thu, 11 Jan 2024 01:28:02 +0000
Message-ID: <280160.patch.ca623fac2d0d@nixpkgs.nixlore.dev>
In-Reply-To: <280160@nixpkgs.nixlore.dev>
References: <280160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280160/commits/ca623fac2d0d49ef47b600f359f900eaeac5a037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed: Segmentation fault (core dumped)
---
 .../hyprwm/hyprpicker/default.nix             | 77 +++++++++----------
 1 file changed, 35 insertions(+), 42 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix b/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
index a4a747fba3f9..c72300c79d11 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
@@ -1,40 +1,35 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, cmake
-, ninja
-, cairo
-, fribidi
-, libGL
-, libdatrie
-, libjpeg
-, libselinux
-, libsepol
-, libthai
-, libxkbcommon
-, pango
-, pcre
-, util-linux
-, wayland
-, wayland-protocols
-, wayland-scanner
-, wlroots
-, libXdmcp
-, debug ? false
+{
+  lib,
+  stdenv,
+  pkg-config,
+  cmake,
+  ninja,
+  cairo,
+  fribidi,
+  libdatrie,
+  libGL,
+  libjpeg,
+  libselinux,
+  libsepol,
+  libthai,
+  libxkbcommon,
+  pango,
+  pcre,
+  utillinux,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  wlroots,
+  libXdmcp,
+  debug ? false,
+  version ? "git",
 }:
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "hyprpicker" + lib.optionalString debug "-debug";
-  version = "0.2.0";
+  inherit version;
+  src = ../.;
 
-  src = fetchFromGitHub {
-    owner = "hyprwm";
-    repo = finalAttrs.pname;
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-bys8S7wuY9FJRLD5WriktWED5Hi7nCKSiNbs1Rvfk4s=";
-  };
-
-  cmakeBuildType = if debug then "Debug" else "Release";
+  cmakeFlags = lib.optional debug "-DCMAKE_BUILD_TYPE=Debug";
 
   nativeBuildInputs = [
     cmake
@@ -45,13 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cairo
     fribidi
-    libGL
     libdatrie
+    libGL
     libjpeg
     libselinux
     libsepol
     libthai
-    libxkbcommon
     pango
     pcre
     wayland
@@ -59,7 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
     wlroots
     libXdmcp
-    util-linux
+    libxkbcommon
+    utillinux
   ];
 
   configurePhase = ''
@@ -90,11 +85,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = with lib; {
-    description = "A wlroots-compatible Wayland color picker that does not suck";
     homepage = "https://github.com/hyprwm/hyprpicker";
+    description = "A wlroots-compatible Wayland color picker that does not suck";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ fufexan ];
-    platforms = wayland.meta.platforms;
-    mainProgram = "hyprpicker";
+    platforms = platforms.linux;
   };
-})
+}
