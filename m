From: "Ben-Miller0" <ben.miller@antimo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glfw3: added vulkan support
Date: Sat, 09 Nov 2024 12:57:55 +0000
Message-ID: <354761.patch.bfd5f3d9ffca@nixpkgs.nixlore.dev>
In-Reply-To: <354761@nixpkgs.nixlore.dev>
References: <354761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354761/commits/bfd5f3d9ffca2e02738198e5c24bc49cf3e37c8f
X-GitHub-Login: Ben-Miller0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glfw3/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index ba77795b05c8..08a7aef50665 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -1,8 +1,23 @@
-{ stdenv, lib, fetchFromGitHub, cmake, pkg-config
-, libGL, libXrandr, libXinerama, libXcursor, libX11, libXi, libXext
-, darwin, fixDarwinDylibNames
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libGL
+, vulkan-loader
+, libXrandr
+, libXinerama
+, libXcursor
+, libX11
+, libXi
+, libXext
+, darwin
+, fixDarwinDylibNames
 , wayland
-, wayland-scanner, wayland-protocols, libxkbcommon, libdecor
+, wayland-scanner
+, wayland-protocols
+, libxkbcommon
+, libdecor
 , withMinecraftPatch ? false
 }:
 let
@@ -51,6 +66,7 @@ stdenv.mkDerivation {
   ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isWindows) [
     "-DCMAKE_C_FLAGS=-D_GLFW_GLX_LIBRARY='\"${lib.getLib libGL}/lib/libGL.so.1\"'"
     "-DCMAKE_C_FLAGS=-D_GLFW_EGL_LIBRARY='\"${lib.getLib libGL}/lib/libEGL.so.1\"'"
+    "-DCMAKE_C_FLAGS=-D_GLFW_VULKAN_LIBRARY='\"${lib.getLib vulkan-loader}/lib/libvulkan.so.1\"'"
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
