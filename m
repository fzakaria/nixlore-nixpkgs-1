From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mesa: make x11 libs dependend on eglPlatform
Date: Tue, 24 Sep 2024 22:15:55 +0000
Message-ID: <344318.patch.cbafebf898cc@nixpkgs.nixlore.dev>
In-Reply-To: <344318@nixpkgs.nixlore.dev>
References: <344318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344318/commits/cbafebf898cc89d7327cdc3418a4f08d547a86be
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/mesa/mesa/-/blob/fd11bbbb90eba6b174371caf07a9b8ca51310730/meson.build?page=3#L402
https://gitlab.freedesktop.org/mesa/mesa/-/blob/fd11bbbb90eba6b174371caf07a9b8ca51310730/meson.build?page=3#L2076-2143
---
 pkgs/development/libraries/mesa/default.nix | 27 +++++++++++++--------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 4919c8fa5b32..f0413e6b9359 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -97,6 +97,8 @@
 }:
 
 let
+  withX11 = lib.elem "x11" eglPlatforms;
+
   rustDeps = [
     {
       pname = "paste";
@@ -217,6 +219,10 @@ in stdenv.mkDerivation {
     (lib.mesonEnable "android-libbacktrace" false)
     (lib.mesonEnable "microsoft-clc" false) # Only relevant on Windows (OpenCL 1.2 API on top of D3D12)
     (lib.mesonEnable "valgrind" withValgrind)
+  ] ++ lib.optionals (!withX11) [
+    (lib.mesonEnable "gallium-vdpau" false)
+    (lib.mesonEnable "glx" false)
+    (lib.mesonEnable "xlib-lease" false)
   ] ++ lib.optionals enablePatentEncumberedCodecs [
     (lib.mesonOption "video-codecs" "all")
   ] ++ lib.optionals needNativeCLC [
@@ -225,7 +231,7 @@ in stdenv.mkDerivation {
 
   strictDeps = true;
 
-  buildInputs = with xorg; [
+  buildInputs = [
     directx-headers
     elfutils
     expat
@@ -235,13 +241,6 @@ in stdenv.mkDerivation {
     libunwind
     libva-minimal
     libvdpau
-    libX11
-    libxcb
-    libXext
-    libXfixes
-    libXrandr
-    libxshmfence
-    libXxf86vm
     llvmPackages.clang
     llvmPackages.clang-unwrapped
     llvmPackages.libclc
@@ -252,9 +251,17 @@ in stdenv.mkDerivation {
     udev
     vulkan-loader
     xcbutilkeysyms
-    xorgproto
     zstd
-  ] ++ lib.optionals (lib.elem "wayland" eglPlatforms) [
+  ] ++ lib.optionals withX11 (with xorg; [
+    libX11
+    libxcb
+    libXext
+    libXfixes
+    libXrandr
+    libxshmfence
+    libXxf86vm
+    xorgproto
+  ]) ++ lib.optionals (lib.elem "wayland" eglPlatforms) [
     wayland
     wayland-protocols
   ] ++ lib.optionals withValgrind [
