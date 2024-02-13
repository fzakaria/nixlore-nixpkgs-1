From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openmvs: add CUDA support
Date: Tue, 13 Feb 2024 09:55:10 +0000
Message-ID: <288492.patch.553fbac7328a@nixpkgs.nixlore.dev>
In-Reply-To: <288492@nixpkgs.nixlore.dev>
References: <288492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288492/commits/553fbac7328ac3d544f0240a7a105c39029efdcf
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmvs/default.nix          | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index 40401769e19c..f2e049b9b486 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -21,6 +21,10 @@
 , stdenv
 , vcg
 , zstd
+, config
+, cudaSupport ? config.cudaSupport
+, cudatoolkit
+, addOpenGLRunpath
 }:
 
 let
@@ -41,7 +45,11 @@ stdenv.mkDerivation rec {
   };
 
   # SSE is enabled by default
-  cmakeFlags = lib.optional (!stdenv.isx86_64) "-DOpenMVS_USE_SSE=OFF";
+  cmakeFlags = lib.optionals (!stdenv.isx86_64) [
+    "-DOpenMVS_USE_SSE=OFF"
+  ] ++ lib.optionals cudaSupport [
+    "-DCMAKE_LIBRARY_PATH=${cudatoolkit}/lib/stubs"
+  ];
 
   buildInputs = [
     boostWithZstd
@@ -60,9 +68,13 @@ stdenv.mkDerivation rec {
     openmp
     python3
     vcg
+  ] ++ lib.optionals cudaSupport [
+    cudatoolkit
   ];
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [ cmake pkg-config ] ++ lib.optionals cudaSupport [
+    addOpenGLRunpath
+  ];
 
   postInstall = ''
     mv $out/bin/OpenMVS/* $out/bin
@@ -70,7 +82,12 @@ stdenv.mkDerivation rec {
     rm $out/bin/Tests
   '';
 
-  doCheck = true;
+  postFixup = lib.optionalString cudaSupport ''
+    addOpenGLRunpath $out/bin/*
+  '';
+
+  # We can't run the tests because they require the opengl run path to be available
+  doCheck = !cudaSupport;
   checkPhase = ''
     runHook preCheck
     ctest
