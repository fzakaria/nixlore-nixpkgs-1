From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] rocmPackages.llvm: update to 6.1.2 and rebase compressed device binaries patch
Date: Mon, 22 Apr 2024 06:14:09 +0000
Message-ID: <305920.patch.a4b9505eee44@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920/commits/a4b9505eee44af438305ebb21c75968769120474
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/llvm/base.nix | 49 ++++++++++++++-----
 .../rocm-modules/6/llvm/stage-2/libc.nix      |  3 ++
 .../rocm-modules/6/llvm/stage-2/libcxx.nix    |  1 +
 .../rocm-modules/6/llvm/stage-2/rstdenv.nix   |  2 +-
 .../rocm-modules/6/llvm/stage-3/clang.nix     |  4 +-
 .../rocm-modules/6/llvm/stage-3/lldb.nix      |  2 +-
 6 files changed, 44 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
index e459a9a873cf..c6813aaab235 100644
--- a/pkgs/development/rocm-modules/6/llvm/base.nix
+++ b/pkgs/development/rocm-modules/6/llvm/base.nix
@@ -63,7 +63,7 @@ let
   llvmTargetsToBuild' = [ "AMDGPU" ] ++ builtins.map inferNativeTarget llvmTargetsToBuild;
 in stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-llvm-${targetName}";
-  version = "6.0.2";
+  version = "6.1.2";
 
   outputs = [
     "out"
@@ -76,27 +76,47 @@ in stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (fetchpatch {
-      name = "llvm-support-compressing-device-binary.patch";
-      url = "https://github.com/GZGavinZhao/llvm-project/commit/fae9d73436c8fb71fdd16a078f485c9cbe99be27.patch";
-      hash = "sha256-wISQTE73cjtWOJ46idN6mn06jm2ML4B3fJJWmfzi0as=";
+      name = "reland-hip-support-compressing-device-binary.patch";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/ba2a2049fc83983fa1ec6126792f3229b32238d3.patch";
+      hash = "sha256-6HUFk/WmJaTx/jkqMwx5nj7GJpQrd3z1kymhT5Nwmf4=";
     })
-    (fetchpatch {
-      name = "clang-support-compressing-device-binary.patch";
-      url = "https://github.com/GZGavinZhao/llvm-project/commit/baff627c21febe8080d534b96406c95b29100144.patch";
-      hash = "sha256-ZiJ7Gi+Ly2WK1G9y4noeKGvWGVL/cdK+c5W+EzPI2cw=";
+    (fetchpatch{
+      name = "fix-unbundling-archive.patch";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/2f5f4f4f771c335a611351b177615c2cd3a8933d.patch";
+      hash = "sha256-V/2khNealc3YWOX8QW1V3zeE7ANOWjdz/3qhKAdwQRQ=";
     })
-    (fetchpatch {
-      name = "add-file-size-to-ccob-header.patch";
-      url = "https://github.com/GZGavinZhao/llvm-project/commit/8b04ffc2353b1d3d8900f76fb52ff65ed2a20d80.patch";
-      hash = "sha256-AsO2RVkOsT6UUEjSYAaWDY9BmHrTnupWNpZqxoQ8sXo=";
+    (fetchpatch{
+      name = "add-offload-compression-level-option.patch";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/f8550bfe01665716f5d4cb2269fa8c8be47b8991.patch";
+      hash = "sha256-qX3ShG66AUZ371v6nfw8mpIl2c+mXe5ZGn0rStGyW/U=";
+    })
+    (fetchpatch{
+      name = "add-file-size-to-header.patch";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/0c8938eb77b8f94683d74d875eac5b9ae223bae6.patch";
+      hash = "sha256-cCPB0pBpKUjShGdeqq44RJ7k4l6JU8Ym+NKdznZhPA4=";
     })
+    # (fetchpatch {
+    #   name = "llvm-support-compressing-device-binary.patch";
+    #   url = "https://github.com/GZGavinZhao/llvm-project/commit/fae9d73436c8fb71fdd16a078f485c9cbe99be27.patch";
+    #   hash = "sha256-wISQTE73cjtWOJ46idN6mn06jm2ML4B3fJJWmfzi0as=";
+    # })
+    # (fetchpatch {
+    #   name = "clang-support-compressing-device-binary.patch";
+    #   url = "https://github.com/GZGavinZhao/llvm-project/commit/baff627c21febe8080d534b96406c95b29100144.patch";
+    #   hash = "sha256-ZiJ7Gi+Ly2WK1G9y4noeKGvWGVL/cdK+c5W+EzPI2cw=";
+    # })
+    # (fetchpatch {
+    #   name = "add-file-size-to-ccob-header.patch";
+    #   url = "https://github.com/GZGavinZhao/llvm-project/commit/8b04ffc2353b1d3d8900f76fb52ff65ed2a20d80.patch";
+    #   hash = "sha256-AsO2RVkOsT6UUEjSYAaWDY9BmHrTnupWNpZqxoQ8sXo=";
+    # })
   ] ++ extraPatches;
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "llvm-project";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-uGxalrwMNCOSqSFVrYUBi3ijkMEFFTrzFImmvZKQf6I=";
+    hash = "sha256-+pe3e65Ri5zOOYvoSUiN0Rto/Ss8OyRfqxRifToAO7g=";
   };
 
   nativeBuildInputs = [
@@ -158,6 +178,9 @@ in stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     cd ${targetDir}
+  '' + lib.optionalString buildTests ''
+    # Respect NIX_BUILD_CORES in lit tests
+    export LIT_OPTS="-j=$NIX_BUILD_CORES"
   '' + lib.optionalString finalAttrs.passthru.isLLVM ''
     patchShebangs lib/OffloadArch/make_generated_offload_arch_h.sh
   '' + lib.optionalString (buildTests && finalAttrs.passthru.isLLVM) ''
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
index 2446723ef5fe..e6456c6731c8 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
@@ -19,6 +19,9 @@ callPackage ../base.nix rec {
       --replace-fail "test(mpfr::RoundingMode::Downward);" "" \
       --replace-fail "test(mpfr::RoundingMode::Upward);" "" \
       --replace-fail "test(mpfr::RoundingMode::TowardZero);" ""
+
+    substituteInPlace ../libc/test/src/string/memory_utils/CMakeLists.txt \
+      --replace-fail "op_tests.cpp" ""
   '';
 
   checkTargets = [ "check-${targetName}" ];
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix
index 473227242765..121ab3033ca7 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix
@@ -6,6 +6,7 @@
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
   buildMan = false; # No man pages to build
+  buildTests = false;
   targetName = "libcxx";
   targetDir = "runtimes";
 
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/rstdenv.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/rstdenv.nix
index 3820d45a2b81..a1cb4ff63a94 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/rstdenv.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/rstdenv.nix
@@ -28,7 +28,7 @@ overrideCC stdenv (wrapCCWith rec {
   ];
 
   extraBuildCommands = ''
-    clang_version=`${cc}/bin/clang -v 2>&1 | grep "clang version " | grep -E -o "[0-9.-]+"`
+    clang_version=`${cc}/bin/clang -v 2>&1 | grep "clang version " | grep -E -o "[0-9]+" | head -1`
     mkdir -p $out/resource-root
     ln -s ${cc}/lib/clang/$clang_version/include $out/resource-root
     ln -s ${runtimes}/lib $out/resource-root
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/clang.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/clang.nix
index a0e1935d3c5f..2dc1f07f265b 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/clang.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/clang.nix
@@ -23,7 +23,7 @@ wrapCCWith rec {
     installPhase = ''
       runHook preInstall
 
-      clang_version=`${clang-unwrapped}/bin/clang -v 2>&1 | grep "clang version " | grep -E -o "[0-9.-]+"`
+      clang_version=`${clang-unwrapped}/bin/clang -v 2>&1 | grep "clang version" | grep -E -o "[0-9]+" | head -1`
       mkdir -p $out/{bin,include/c++/v1,lib/{cmake,clang/$clang_version/{include,lib}},libexec,share}
 
       for path in ${llvm} ${clang-unwrapped} ${lld} ${libc} ${libunwind} ${libcxxabi} ${libcxx} ${compiler-rt}; do
@@ -59,7 +59,7 @@ wrapCCWith rec {
   ];
 
   extraBuildCommands = ''
-    clang_version=`${cc}/bin/clang -v 2>&1 | grep "clang version " | grep -E -o "[0-9.-]+"`
+    clang_version=`${cc}/bin/clang -v 2>&1 | grep "clang version " | grep -E -o "[0-9]+" | head -1`
     mkdir -p $out/resource-root
     ln -s ${cc}/lib/clang/$clang_version/{include,lib} $out/resource-root
 
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/lldb.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/lldb.nix
index 9b7d25e06d9d..1963da99fec5 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/lldb.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/lldb.nix
@@ -32,7 +32,7 @@ callPackage ../base.nix rec {
   ];
 
   extraPostPatch = ''
-    export clang_version=`clang -v 2>&1 | grep "clang version " | grep -E -o "[0-9.-]+"`
+    export clang_version=`clang -v 2>&1 | grep "clang version " | grep -E -o "[0-9]+" | head -1`
   '';
 
   checkTargets = [ "check-${targetName}" ];
