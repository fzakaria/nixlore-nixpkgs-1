From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/71] ctranslate2: use lib.strings.cmake* functionality
Date: Tue, 23 Apr 2024 03:54:28 +0000
Message-ID: <306172.patch.d3827323918c@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/d3827323918c166b96fbb91d4b797ab03536ed4f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ctranslate2/default.nix         | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/ctranslate2/default.nix b/pkgs/development/libraries/ctranslate2/default.nix
index 94cefc99e7d1..6d80b7769164 100644
--- a/pkgs/development/libraries/ctranslate2/default.nix
+++ b/pkgs/development/libraries/ctranslate2/default.nix
@@ -20,7 +20,7 @@
 }:
 
 let
-  cmakeBool = b: if b then "ON" else "OFF";
+  inherit (lib.strings) cmakeBool cmakeFeature;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ctranslate2";
@@ -44,15 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
     # https://opennmt.net/CTranslate2/installation.html#build-options
     # https://github.com/OpenNMT/CTranslate2/blob/54810350e662ebdb01ecbf8e4a746f02aeff1dd7/python/tools/prepare_build_environment_linux.sh#L53
     # https://github.com/OpenNMT/CTranslate2/blob/59d223abcc7e636c1c2956e62482bc3299cc7766/python/tools/prepare_build_environment_macos.sh#L12
-    "-DOPENMP_RUNTIME=COMP"
-    "-DWITH_CUDA=${cmakeBool withCUDA}"
-    "-DWITH_CUDNN=${cmakeBool withCuDNN}"
-    "-DWITH_DNNL=${cmakeBool withOneDNN}"
-    "-DWITH_OPENBLAS=${cmakeBool withOpenblas}"
-    "-DWITH_RUY=${cmakeBool withRuy}"
-    "-DWITH_MKL=${cmakeBool withMkl}"
-  ]
-  ++ lib.optional stdenv.isDarwin "-DWITH_ACCELERATE=ON";
+    (cmakeFeature "OPENMP_RUNTIME" "COMP")
+    (cmakeBool "WITH_CUDA" withCUDA)
+    (cmakeBool "WITH_CUDNN" withCuDNN)
+    (cmakeBool "WITH_DNNL" withOneDNN)
+    (cmakeBool "WITH_OPENBLAS" withOpenblas)
+    (cmakeBool "WITH_RUY" withRuy)
+    (cmakeBool "WITH_MKL" withMkl)
+    (cmakeBool "WITH_ACCELERATE" stdenv.isDarwin)
+  ];
 
   buildInputs = lib.optionals withMkl [
     mkl
