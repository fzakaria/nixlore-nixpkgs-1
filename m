From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencl-clang: 14.0.0-unstable-2024-07-09 -> 15.0.1, use --replace-fail
Date: Wed, 23 Apr 2025 14:49:16 +0000
Message-ID: <401140.patch.8d5ea4715e80@nixpkgs.nixlore.dev>
In-Reply-To: <401140@nixpkgs.nixlore.dev>
References: <401140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401140/commits/8d5ea4715e800fa2de7e0a686efaac6f9b8b0f6a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-clang/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix
index 3a195fc68aa6..0d31c8f5b920 100644
--- a/pkgs/by-name/op/opencl-clang/package.nix
+++ b/pkgs/by-name/op/opencl-clang/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   cmake,
   git,
-  llvmPackages_14,
+  llvmPackages_15,
   spirv-llvm-translator,
   buildWithPatches ? true,
 }:
@@ -23,7 +23,7 @@ let
         '';
     });
 
-  llvmPkgs = llvmPackages_14;
+  llvmPkgs = llvmPackages_15;
   inherit (llvmPkgs) llvm;
   spirv-llvm-translator' = spirv-llvm-translator.override { inherit llvm; };
   libclang = if buildWithPatches then passthru.libclang else llvmPkgs.libclang;
@@ -46,8 +46,8 @@ let
       postPatch = ''
         for filename in patches/clang/*.patch; do
           substituteInPlace "$filename" \
-            --replace "a/clang/" "a/" \
-            --replace "b/clang/" "b/"
+            --replace-fail "a/clang/" "a/" \
+            --replace-fail "b/clang/" "b/"
         done
       '';
 
@@ -58,14 +58,13 @@ let
     };
   };
 
-  version = "14.0.0-unstable-2024-07-09";
+  version = "15.0.1";
   src = applyPatches {
     src = fetchFromGitHub {
       owner = "intel";
       repo = "opencl-clang";
-      # https://github.com/intel/opencl-clang/compare/ocl-open-140
-      rev = "470cf0018e1ef6fc92eda1356f5f31f7da452abc";
-      hash = "sha256-Ja+vJ317HI3Nh45kcAMhyLVTIqyy6pE5KAsKs4ou9J8=";
+      tag = "v${version}";
+      hash = "sha256-mUqxe3lZQdhz/CRE1+NU2q5g2Taxlh7nzPwUHOB6I0c=";
     };
 
     patches = [
@@ -78,13 +77,13 @@ let
       ''
         # fix not be able to find clang from PATH
         substituteInPlace cl_headers/CMakeLists.txt \
-          --replace " NO_DEFAULT_PATH" ""
+          --replace-fail " NO_DEFAULT_PATH" ""
       ''
       + lib.optionalString stdenv.hostPlatform.isDarwin ''
         # Uses linker flags that are not supported on Darwin.
         sed -i -e '/SET_LINUX_EXPORTS_FILE/d' CMakeLists.txt
         substituteInPlace CMakeLists.txt \
-          --replace '-Wl,--no-undefined' ""
+          --replace-fail '-Wl,--no-undefined' ""
       '';
   };
 in
