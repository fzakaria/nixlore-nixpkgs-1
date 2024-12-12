From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] stage suffix
Date: Thu, 12 Dec 2024 01:59:18 +0000
Message-ID: <364423.patch.c192d1580ef5@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/c192d1580ef5b0cb42d3171c7d104e6e61aa2785
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocm-modules/6/llvm/stage-3/clang-tools-extra.nix            | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-3/flang.nix           | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix          | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-3/lldb.nix            | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-3/mlir.nix            | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-3/openmp.nix          | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-3/polly.nix           | 1 +
 pkgs/development/rocm-modules/6/llvm/stage-3/pstl.nix            | 1 +
 8 files changed, 8 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/clang-tools-extra.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/clang-tools-extra.nix
index d18673ecb3db..85dca68bca37 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/clang-tools-extra.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/clang-tools-extra.nix
@@ -8,6 +8,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage3";
   buildTests = false; # `invalid operands to binary expression ('std::basic_stringstream<char>' and 'const llvm::StringRef')`
   targetName = "clang-tools-extra";
 
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/flang.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/flang.nix
index 421663dcb1b7..cc5d5fb499c1 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/flang.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/flang.nix
@@ -9,6 +9,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage3";
   targetName = "flang";
   targetDir = targetName;
 
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix
index c395dd792db0..d601c7bdd5c4 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix
@@ -10,6 +10,7 @@ let
   spirv = (spirv-llvm-translator.override { inherit llvm; });
 in callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage3";
   buildDocs = false; # No documentation to build
   buildMan = false; # No man pages to build
   targetName = "libclc";
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/lldb.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/lldb.nix
index 9b7d25e06d9d..b1dea44de2ce 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/lldb.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/lldb.nix
@@ -12,6 +12,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage3";
   buildTests = false; # FIXME: Bad pathing for clang executable in tests, using relative path most likely
   targetName = "lldb";
   targetDir = targetName;
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/mlir.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/mlir.nix
index 7611a30165a7..c689e88fd9f1 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/mlir.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/mlir.nix
@@ -11,6 +11,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage3";
   buildDocs = false; # No decent way to hack this to work
   buildMan = false; # No man pages to build
   targetName = "mlir";
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/openmp.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/openmp.nix
index 5fd7b6fd9aa3..4996d9c09bdd 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/openmp.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/openmp.nix
@@ -17,6 +17,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage3";
   targetName = "openmp";
   targetDir = targetName;
   extraNativeBuildInputs = [ perl ];
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/polly.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/polly.nix
index da5c2e16f5d3..2c160a768668 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/polly.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/polly.nix
@@ -5,6 +5,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage3";
   targetName = "polly";
   targetDir = targetName;
 
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/pstl.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/pstl.nix
index dc7d7cd6ccbf..3f65f55874d0 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-3/pstl.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-3/pstl.nix
@@ -5,6 +5,7 @@
 
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
+  nameSuffix = "-stage3";
   buildDocs = false; # No documentation to build
   buildMan = false; # No man pages to build
   buildTests = false; # Too many errors
