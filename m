From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvise: use current llvm-18, not pinned llvm-14
Date: Fri, 25 Oct 2024 16:37:14 +0000
Message-ID: <351224.patch.6f424b30831f@nixpkgs.nixlore.dev>
In-Reply-To: <351224@nixpkgs.nixlore.dev>
References: <351224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351224/commits/6f424b30831fb585ecde0003c3a8bb0f90e7acd2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pin is outdated. It matched the times when `nixpkgs` used very old
`llvm` by default. Nowadays it should be fine to use something newer.
---
 pkgs/development/tools/misc/cvise/default.nix | 13 +++++--------
 pkgs/top-level/all-packages.nix               |  5 +----
 2 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/misc/cvise/default.nix b/pkgs/development/tools/misc/cvise/default.nix
index d74dfaa7e760..889027116c42 100644
--- a/pkgs/development/tools/misc/cvise/default.nix
+++ b/pkgs/development/tools/misc/cvise/default.nix
@@ -1,12 +1,10 @@
 { lib
 , buildPythonApplication
 , fetchFromGitHub
-, clang-tools
 , cmake
 , colordiff
 , flex
-, libclang
-, llvm
+, llvmPackages
 , unifdef
 , chardet
 , pebble
@@ -45,13 +43,12 @@ buildPythonApplication rec {
   nativeBuildInputs = [
     cmake
     flex
-    llvm.dev
   ];
 
   buildInputs = [
-    libclang
-    llvm
-    llvm.dev
+    llvmPackages.clang-unwrapped
+    llvmPackages.libclang
+    llvmPackages.llvm
     unifdef
   ];
 
@@ -69,7 +66,7 @@ buildPythonApplication rec {
   cmakeFlags = [
     # By default `cvise` looks it up in `llvm` bin directory. But
     # `nixpkgs` moves it into a separate derivation.
-    "-DCLANG_FORMAT_PATH=${clang-tools}/bin/clang-format"
+    "-DCLANG_FORMAT_PATH=${llvmPackages.clang-tools}/bin/clang-format"
   ];
 
   disabledTests = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38019396a035..62527848f91f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8303,10 +8303,7 @@ with pkgs;
 
   css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
 
-  cvise = python3Packages.callPackage ../development/tools/misc/cvise {
-    # cvise keeps up with fresh llvm releases and supports wide version range
-    inherit (llvmPackages_14) llvm libclang;
-  };
+  cvise = python3Packages.callPackage ../development/tools/misc/cvise { };
 
   dbt = with python3Packages; toPythonApplication dbt-core;
 
