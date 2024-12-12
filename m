From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] rocmPackages/llvm: Add stage-specific suffix to derivation names
Date: Thu, 12 Dec 2024 01:59:13 +0000
Message-ID: <364423.patch.1f39469d946d@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/1f39469d946d18a6fe10abaf199e8a7149bfcf06
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/llvm/base.nix                  | 3 ++-
 .../rocm-modules/6/llvm/stage-1/clang-unwrapped.nix            | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-1/lld.nix           | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-1/llvm.nix          | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-1/runtimes.nix      | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-2/compiler-rt.nix   | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix          | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix        | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-2/libcxxabi.nix     | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-2/libunwind.nix     | 1 +
 10 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
index a915a9735365..e6436fd88f85 100644
--- a/pkgs/development/rocm-modules/6/llvm/base.nix
+++ b/pkgs/development/rocm-modules/6/llvm/base.nix
@@ -3,6 +3,7 @@
 , gcc13Stdenv
 , fetchFromGitHub
 , rocmUpdateScript
+, nameSuffix
 , pkg-config
 , cmake
 , ninja
@@ -60,7 +61,7 @@ let
   inferNativeTarget = t: if t == "NATIVE" then llvmNativeTarget else t;
   llvmTargetsToBuild' = [ "AMDGPU" ] ++ builtins.map inferNativeTarget llvmTargetsToBuild;
 in stdenv.mkDerivation (finalAttrs: {
-  pname = "rocm-llvm-${targetName}";
+  pname = "rocm-llvm-${targetName}${nameSuffix}";
   version = "6.2.2";
 
   outputs = [
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix b/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix
index 6bbde80ec05d..19bb94e92480 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix
@@ -6,6 +6,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage1";
   targetName = "clang-unwrapped";
   targetDir = "clang";
   extraBuildInputs = [ llvm ];
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-1/lld.nix b/pkgs/development/rocm-modules/6/llvm/stage-1/lld.nix
index 5ca8bca25a33..b4574bef8885 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-1/lld.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-1/lld.nix
@@ -6,6 +6,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage1";
   buildMan = false; # No man pages to build
   targetName = "lld";
   targetDir = targetName;
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-1/llvm.nix b/pkgs/development/rocm-modules/6/llvm/stage-1/llvm.nix
index ad4981aa435b..0a92984663cf 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-1/llvm.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-1/llvm.nix
@@ -5,6 +5,7 @@
 
 callPackage ../base.nix {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage1";
   requiredSystemFeatures = [ "big-parallel" ];
   isBroken = stdenv.hostPlatform.isAarch64; # https://github.com/ROCm/ROCm/issues/1831#issuecomment-1278205344
 }
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-1/runtimes.nix b/pkgs/development/rocm-modules/6/llvm/stage-1/runtimes.nix
index 0364a02e6e59..5971e28479bc 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-1/runtimes.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-1/runtimes.nix
@@ -7,6 +7,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage1";
   buildDocs = false;
   buildMan = false;
   buildTests = false;
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/compiler-rt.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/compiler-rt.nix
index 3b8e41705e1a..339a036b84f7 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/compiler-rt.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/compiler-rt.nix
@@ -8,6 +8,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage2";
   buildDocs = false; # No documentation to build
   buildMan = false; # No man pages to build
   targetName = "compiler-rt";
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
index 2446723ef5fe..ea3df0b99cf4 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
@@ -5,6 +5,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage2";
   buildMan = false; # No man pages to build
   targetName = "libc";
   targetDir = "runtimes";
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix
index 473227242765..97a804f817cd 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/libcxx.nix
@@ -5,6 +5,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage2";
   buildMan = false; # No man pages to build
   targetName = "libcxx";
   targetDir = "runtimes";
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/libcxxabi.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/libcxxabi.nix
index e15ec777ff61..2ac94f37e6ae 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/libcxxabi.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/libcxxabi.nix
@@ -5,6 +5,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage2";
   buildDocs = false; # No documentation to build
   buildMan = false; # No man pages to build
   targetName = "libcxxabi";
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/libunwind.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/libunwind.nix
index 3d599e0d4b32..4b322ffdc01f 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/libunwind.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/libunwind.nix
@@ -5,6 +5,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage2";
   buildMan = false; # No man pages to build
   targetName = "libunwind";
   targetDir = "runtimes";
