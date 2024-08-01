From: "abalu" <abalu@greenkeypartners.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add eve/hmac & Check Clang over darwin for openmp
Date: Thu, 01 Aug 2024 18:12:48 +0000
Message-ID: <331575.patch.70bab1504603@nixpkgs.nixlore.dev>
In-Reply-To: <331575@nixpkgs.nixlore.dev>
References: <331575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331575/commits/70bab1504603789a953b9df28877dc7bba2707c5
X-GitHub-Login: asishbalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expressive-vector-engine/package.nix | 12 +++++++++---
 pkgs/by-name/hm/hmac_sha256/package.nix              |  6 ++++++
 pkgs/development/libraries/xgboost/default.nix       | 11 +++++++----
 3 files changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ex/expressive-vector-engine/package.nix b/pkgs/by-name/ex/expressive-vector-engine/package.nix
index 20fef9965f04..8cacb8881c9c 100644
--- a/pkgs/by-name/ex/expressive-vector-engine/package.nix
+++ b/pkgs/by-name/ex/expressive-vector-engine/package.nix
@@ -10,15 +10,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "expressive-vector-engine";
-  version = finalAttrs.src.rev;
+  version = "2024-07-23";
 
   src = fetchFromGitHub {
     owner = "jfalcou";
     repo = "eve";
-    rev = "v2023.02.15";
-    hash = "sha256-k7dDtLR9PoJp9SR0z4j6uNwm8JOJQiHXbr09kXtRJ7g=";
+    rev = "df1cac9ccc510ce9841501fbbe6a166a6e7ad5ae";
+    hash = "sha256-prtzUc1hlskQPv7FI5B0PEEVsq3nolYM48DjNO+bwxU=";
   };
 
+  outputs = [ "out" "dev" ];
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -32,6 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    moveToOutput "lib/*/*.cmake" "$dev"
+  '';
+
   meta = {
     description = ''
       Expressive Vector Engine - SIMD in C++ Goes Brrrr
diff --git a/pkgs/by-name/hm/hmac_sha256/package.nix b/pkgs/by-name/hm/hmac_sha256/package.nix
index 52daf81fed6d..8e6b8b561b08 100644
--- a/pkgs/by-name/hm/hmac_sha256/package.nix
+++ b/pkgs/by-name/hm/hmac_sha256/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6Zl5qfd22x5P1+ZlqIyH6w1dcnzOhxMJaARMa7yxShU=";
   };
 
+  outputs = [ "out" "dev" ];
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -29,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
   meta = {
     description = ''
       Minimal HMAC-SHA256 implementation in C / C++
diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
index e5432430cac3..db81e07468d9 100644
--- a/pkgs/development/libraries/xgboost/default.nix
+++ b/pkgs/development/libraries/xgboost/default.nix
@@ -67,12 +67,13 @@ effectiveStdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ cmake ]
-    ++ lib.optionals effectiveStdenv.isDarwin [ llvmPackages.openmp ]
+    ++ lib.optional effectiveStdenv.cc.isClang llvmPackages.openmp
     ++ lib.optionals cudaSupport [ autoAddDriverRunpath ]
     ++ lib.optionals rLibrary [ R ];
 
   buildInputs = [ gtest ] ++ lib.optional cudaSupport cudaPackages.cudatoolkit
-    ++ lib.optional ncclSupport cudaPackages.nccl;
+    ++ lib.optional ncclSupport cudaPackages.nccl
+    ++ lib.optional effectiveStdenv.cc.isClang llvmPackages.openmp;
 
   propagatedBuildInputs = lib.optionals rLibrary [
     rPackages.data_table
@@ -80,14 +81,16 @@ effectiveStdenv.mkDerivation rec {
     rPackages.Matrix
   ];
 
-  cmakeFlags = lib.optionals doCheck [ "-DGOOGLE_TEST=ON" ]
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_STATIC_LIB" effectiveStdenv.hostPlatform.isStatic)
+  ] ++ lib.optionals doCheck [ "-DGOOGLE_TEST=ON" ]
     ++ lib.optionals cudaSupport [
     "-DUSE_CUDA=ON"
     # Their CMakeLists.txt does not respect CUDA_HOST_COMPILER, instead using the CXX compiler.
     # https://github.com/dmlc/xgboost/blob/ccf43d4ba0a94e2f0a3cc5a526197539ae46f410/CMakeLists.txt#L145
     "-DCMAKE_C_COMPILER=${effectiveStdenv.cc}/bin/gcc"
     "-DCMAKE_CXX_COMPILER=${effectiveStdenv.cc}/bin/g++"
-  ] ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ]
+  ]++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ]
     ++ lib.optionals rLibrary [ "-DR_LIB=ON" ];
 
   preConfigure = lib.optionals rLibrary ''
