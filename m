From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] rocmPackages: build composable_kernel with compressed device binaries
Date: Mon, 22 Apr 2024 06:14:07 +0000
Message-ID: <305920.patch.f304d65adba6@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920/commits/f304d65adba63d10240288fd9c9152cac7ed5145
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../6/composable_kernel/default.nix           | 35 ++++++++++++-------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index ac360482f4af..6f27ff82b65a 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
@@ -41,11 +41,16 @@ stdenv.mkDerivation (finalAttrs: {
     clang-tools-extra
   ];
 
-  buildInputs = [ openmp ];
+  buildInputs = lib.optionals (buildTests || buildExamples) [
+    openmp
+  ];
 
   cmakeFlags = [
     "-DCMAKE_C_COMPILER=hipcc"
     "-DCMAKE_CXX_COMPILER=hipcc"
+    "-DBUILD_DEV=OFF"
+  ] ++ lib.optionals (!buildTests && !buildExamples) [
+    "-DINSTANCES_ONLY=ON"
   ] ++ lib.optionals (gpuTargets != [ ]) [
     "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
     "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
@@ -53,18 +58,22 @@ stdenv.mkDerivation (finalAttrs: {
     "-DGOOGLETEST_DIR=${gtest.src}" # Custom linker names
   ];
 
-  # No flags to build selectively it seems...
-  postPatch = lib.optionalString (!buildTests) ''
-    substituteInPlace CMakeLists.txt \
-      --replace "add_subdirectory(test)" ""
-  '' + lib.optionalString (!buildExamples) ''
-    substituteInPlace CMakeLists.txt \
-      --replace "add_subdirectory(example)" ""
-  '' + ''
-    substituteInPlace CMakeLists.txt \
-      --replace "add_subdirectory(profiler)" ""
-  ''
-  ;
+  env = {
+    OFFLOAD_BUNDLER_COMPRESS = "1";
+  };
+
+  # # No flags to build selectively it seems...
+  # postPatch = lib.optionalString (!buildTests) ''
+  #   substituteInPlace CMakeLists.txt \
+  #     --replace "add_subdirectory(test)" ""
+  # '' + lib.optionalString (!buildExamples) ''
+  #   substituteInPlace CMakeLists.txt \
+  #     --replace "add_subdirectory(example)" ""
+  # '' + ''
+  #   substituteInPlace CMakeLists.txt \
+  #     --replace "add_subdirectory(profiler)" ""
+  # ''
+  # ;
 
   postInstall = lib.optionalString buildTests ''
     mkdir -p $test/bin
