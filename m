From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] directx-shader-compiler: move to finalAttrs, cleanup
Date: Thu, 01 Aug 2024 01:41:27 +0000
Message-ID: <331415.patch.c841a495188b@nixpkgs.nixlore.dev>
In-Reply-To: <331415@nixpkgs.nixlore.dev>
References: <331415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331415/commits/c841a495188bf4123a3d6a8b3e90145e1ccd37ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apply nixfmt-rfc-style
---
 .../directx-shader-compiler/default.nix       | 41 ++++++++++++++-----
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/graphics/directx-shader-compiler/default.nix b/pkgs/tools/graphics/directx-shader-compiler/default.nix
index 15ef8be57798..11deeca44d06 100644
--- a/pkgs/tools/graphics/directx-shader-compiler/default.nix
+++ b/pkgs/tools/graphics/directx-shader-compiler/default.nix
@@ -1,22 +1,38 @@
-{ lib, stdenv, fetchFromGitHub, cmake, ninja, python3, git }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  python3,
+  git,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "directx-shader-compiler";
   version = "1.8.2407";
 
   # Put headers in dev, there are lot of them which aren't necessary for
   # using the compiler binary.
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "DirectXShaderCompiler";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-7quRcuY3SAuGuS4Slz476WxJ7GHMjJmT2Jmb8kdmsI8=";
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake git ninja python3 ];
+  nativeBuildInputs = [
+    cmake
+    git
+    ninja
+    python3
+  ];
 
   cmakeFlags = [ "-C../cmake/caches/PredefinedParams.cmake" ];
 
@@ -27,17 +43,22 @@ stdenv.mkDerivation rec {
   # The following is based on the CI script:
   # https://github.com/microsoft/DirectXShaderCompiler/blob/master/appveyor.yml#L63-L66
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/lib $dev/include
     mv bin/dxc* $out/bin/
     mv lib/libdxcompiler.so* lib/libdxcompiler.*dylib $out/lib/
     cp -r $src/include/dxc $dev/include/
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Compiler to compile HLSL programs into DXIL and SPIR-V";
     homepage = "https://github.com/microsoft/DirectXShaderCompiler";
-    platforms = with platforms; linux ++ darwin;
-    license = licenses.ncsa;
-    maintainers = with maintainers; [ expipiplus1 Flakebi ];
+    platforms = with lib.platforms; linux ++ darwin;
+    license = lib.licenses.ncsa;
+    maintainers = with lib.maintainers; [
+      expipiplus1
+      Flakebi
+    ];
   };
-}
+})
