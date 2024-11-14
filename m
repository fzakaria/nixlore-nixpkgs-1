From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vulkan-loader: format
Date: Thu, 14 Nov 2024 17:40:21 +0000
Message-ID: <355949.patch.8f8912502310@nixpkgs.nixlore.dev>
In-Reply-To: <355949@nixpkgs.nixlore.dev>
References: <355949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355949/commits/8f891250231002e5610e54d01fddf52e65bc7e14
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-loader/package.nix | 51 +++++++++++++++++------
 1 file changed, 39 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index 0b94d331b40f..d15176cd6ef5 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -1,6 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, pkg-config, libX11, libxcb
-, libXrandr, wayland, moltenvk, vulkan-headers, addDriverRunpath
-, testers }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  libX11,
+  libxcb,
+  libXrandr,
+  wayland,
+  moltenvk,
+  vulkan-headers,
+  addDriverRunpath,
+  testers,
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-loader";
@@ -13,7 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6GHZUiYL3gDWN61SaLiD/3xXSoQb1rx6U5eu1cl8ZwM=";
   };
 
-  patches = [ ./fix-pkgconfig.patch ]
+  patches =
+    [ ./fix-pkgconfig.patch ]
     ++ lib.optionals stdenv.hostPlatform.is32bit [
       # Backport patch to support 64-bit inodes on 32-bit systems
       # FIXME: remove in next update
@@ -23,16 +37,29 @@ stdenv.mkDerivation (finalAttrs: {
       })
     ];
 
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ vulkan-headers ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ libX11 libxcb libXrandr wayland ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs =
+    [ vulkan-headers ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libX11
+      libxcb
+      libXrandr
+      wayland
+    ];
 
-  cmakeFlags = [ "-DCMAKE_INSTALL_INCLUDEDIR=${vulkan-headers}/include" ]
+  cmakeFlags =
+    [ "-DCMAKE_INSTALL_INCLUDEDIR=${vulkan-headers}/include" ]
     ++ lib.optional stdenv.hostPlatform.isDarwin "-DSYSCONFDIR=${moltenvk}/share"
     ++ lib.optional stdenv.hostPlatform.isLinux "-DSYSCONFDIR=${addDriverRunpath.driverLink}/share"
     ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "-DUSE_GAS=OFF";
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   doInstallCheck = true;
 
@@ -51,9 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "LunarG Vulkan loader";
-    homepage    = "https://www.lunarg.com";
-    platforms   = platforms.unix ++ platforms.windows;
-    license     = licenses.asl20;
+    homepage = "https://www.lunarg.com";
+    platforms = platforms.unix ++ platforms.windows;
+    license = licenses.asl20;
     maintainers = [ maintainers.ralith ];
     broken = finalAttrs.version != vulkan-headers.version;
     pkgConfigModules = [ "vulkan" ];
