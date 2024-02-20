From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opensubdiv: modernize package
Date: Tue, 20 Feb 2024 02:45:53 +0000
Message-ID: <290096.patch.b9adc054a8d3@nixpkgs.nixlore.dev>
In-Reply-To: <290096@nixpkgs.nixlore.dev>
References: <290096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290096/commits/b9adc054a8d3a4c54fc1520d58d04cdb8b8225f2
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rec -> finalAttrs
sha256 -> hash
rev -> tag

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/op/opensubdiv/package.nix | 36 +++++++++++++-------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index f44e4420313f..588993c98e37 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -17,15 +17,15 @@
   darwin,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opensubdiv";
   version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = "PixarAnimationStudios";
     repo = "OpenSubdiv";
-    rev = "v${lib.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "sha256-liy6pQyWMk7rw0usrCoLGzZLO7RAg0z2pV/GF2NnOkE=";
+    tag = "v${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-liy6pQyWMk7rw0usrCoLGzZLO7RAg0z2pV/GF2NnOkE=";
   };
 
   outputs = [
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
       pkg-config
       python3
     ]
-    ++ lib.optional cudaSupport [
+    ++ lib.optionals cudaSupport [
       cudaPackages.cuda_nvcc
     ];
   buildInputs =
@@ -84,21 +84,21 @@ stdenv.mkDerivation rec {
 
   cmakeFlags =
     [
-      "-DNO_TUTORIALS=1"
-      "-DNO_REGRESSION=1"
-      "-DNO_EXAMPLES=1"
-      (lib.cmakeBool "NO_DX" stdenv.hostPlatform.isWindows)
-      (lib.cmakeBool "NO_METAL" (!stdenv.hostPlatform.isDarwin))
-      (lib.cmakeBool "NO_OPENCL" (!openclSupport))
-      (lib.cmakeBool "NO_CUDA" (!cudaSupport))
+      (lib.mapAttrsToList lib.cmakeBool {
+        NO_TUTORIALS = true;
+        NO_REGRESSION = true;
+        NO_EXAMPLES = true;
+        NO_DX = stdenv.hostPlatform.isWindows;
+        NO_METAL = !stdenv.hostPlatform.isDarwin;
+        NO_OPENCL = !openclSupport;
+        NO_CUDA = !cudaSupport;
+      })
     ]
     ++ lib.optionals (stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin) [
-      "-DGLEW_INCLUDE_DIR=${glew.dev}/include"
-      "-DGLEW_LIBRARY=${glew.dev}/lib"
-    ]
-    ++ lib.optionals cudaSupport [
-    ]
-    ++ lib.optionals (!openclSupport) [
+      (lib.mapAttrsToList lib.cmakeFeature {
+        GLEW_INCLUDE_DIR = "${glew.dev}/include";
+        GLEW_LIBRARY = "${glew.dev}/lib";
+      })
     ];
 
   preBuild =
@@ -128,4 +128,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     license = lib.licenses.asl20;
   };
-}
+})
