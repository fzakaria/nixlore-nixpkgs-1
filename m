From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mandelbulber: cleanup/add tests
Date: Wed, 18 Jun 2025 21:54:52 +0000
Message-ID: <417971.patch.fff79c396505@nixpkgs.nixlore.dev>
In-Reply-To: <417971@nixpkgs.nixlore.dev>
References: <417971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417971/commits/fff79c396505b9ff3afcc1398704009629058581
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has a test suite, but it's run by just using the --test option on
the main program. So I added it to passthru.tests. This required switching to
finalAttrs (so I could use finalPackage).
---
 .../graphics/mandelbulber/default.nix         | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/mandelbulber/default.nix b/pkgs/applications/graphics/mandelbulber/default.nix
index c00ba7439514..00e61c66a7f1 100644
--- a/pkgs/applications/graphics/mandelbulber/default.nix
+++ b/pkgs/applications/graphics/mandelbulber/default.nix
@@ -2,6 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  runCommand,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
   libpng,
   gsl,
   libsndfile,
@@ -15,14 +18,14 @@
 assert withOpenCL -> opencl-clhpp != null;
 assert withOpenCL -> ocl-icd != null;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mandelbulber";
   version = "2.33";
 
   src = fetchFromGitHub {
     owner = "buddhi1980";
     repo = "mandelbulber2";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-3PPgH9E+k2DFm8ib1bmvTsllQ9kYi3oLDwPHcs1Otac=";
   };
 
@@ -45,13 +48,25 @@ stdenv.mkDerivation rec {
       ocl-icd
     ];
 
-  sourceRoot = "${src.name}/mandelbulber2";
+  sourceRoot = "${finalAttrs.src.name}/mandelbulber2";
 
   qmakeFlags = [
     "SHARED_PATH=${placeholder "out"}"
     (if withOpenCL then "qmake/mandelbulber-opencl.pro" else "qmake/mandelbulber.pro")
   ];
 
+  passthru = {
+    tests = {
+      test = runCommand "mandelbulber2-test" {
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          writableTmpDirAsHomeHook
+        ];
+      } "mandelbulber2 --test && touch $out";
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "3D fractal rendering engine";
     mainProgram = "mandelbulber2";
@@ -61,4 +76,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ kovirobi ];
   };
-}
+})
