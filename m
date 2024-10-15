From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmtk: darwin
Date: Tue, 15 Oct 2024 07:51:30 +0000
Message-ID: <348718.patch.9f1d63f8d46b@nixpkgs.nixlore.dev>
In-Reply-To: <348718@nixpkgs.nixlore.dev>
References: <348718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348718/commits/9f1d63f8d46b7ed89f3b6c0ea41777735a030eef
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the Darwin build. It required the same c++ standard setting as other platforms.
Moved the options to cmake format too.
---
 pkgs/applications/science/biology/cmtk/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/biology/cmtk/default.nix b/pkgs/applications/science/biology/cmtk/default.nix
index 1263f8194c9f..531f9047ba2b 100644
--- a/pkgs/applications/science/biology/cmtk/default.nix
+++ b/pkgs/applications/science/biology/cmtk/default.nix
@@ -18,6 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-iE164NCOSOypZLLZfZy9RTyrS+YnY9ECqfb4QhlsMS4=";
   };
 
+  postPatch = ''
+    substituteInPlace apps/vtkxform.cxx --replace-fail \
+      "float xyzFloat[3] = { xyz[0], xyz[1], xyz[2] };" \
+      "float xyzFloat[3] = { (float)xyz[0], (float)xyz[1], (float)xyz[2] };"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
@@ -28,10 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
     llvmPackages.openmp
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    (lib.optionalString stdenv.cc.isGNU "-std=c++11")
-    (lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing")
-    (lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "-Dfinite=isfinite")
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "14")
+  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Dfinite=isfinite")
   ];
 
   meta = with lib; {
