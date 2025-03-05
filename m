From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{19,20,git}.bolt: move patches out of common
Date: Wed, 05 Mar 2025 05:37:48 +0000
Message-ID: <387188.patch.695ae4493a7f@nixpkgs.nixlore.dev>
In-Reply-To: <387188@nixpkgs.nixlore.dev>
References: <387188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387188/commits/695ae4493a7f5f220b6710f5b09d748841c1f1f5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/bolt/default.nix         | 14 +++++++++++++-
 pkgs/development/compilers/llvm/common/default.nix | 10 ----------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
index 9bc078df0e44..716331738a51 100644
--- a/pkgs/development/compilers/llvm/common/bolt/default.nix
+++ b/pkgs/development/compilers/llvm/common/bolt/default.nix
@@ -15,11 +15,12 @@
   buildLlvmTools,
   patches ? [ ],
   devExtraCmakeFlags ? [ ],
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bolt";
-  inherit version patches;
+  inherit version;
 
   # Blank llvm dir just so relative path works
   src = runCommand "bolt-src-${finalAttrs.version}" { inherit (monorepoSrc) passthru; } (
@@ -41,6 +42,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/bolt";
 
+  patches = lib.optionals (lib.versions.major release_version == "19") [
+    (fetchpatch {
+      url = "https://github.com/llvm/llvm-project/commit/abc2eae68290c453e1899a94eccc4ed5ea3b69c1.patch";
+      hash = "sha256-oxCxOjhi5BhNBEraWalEwa1rS3Mx9CuQgRVZ2hrbd7M=";
+    })
+    (fetchpatch {
+      url = "https://github.com/llvm/llvm-project/commit/5909979869edca359bcbca74042c2939d900680e.patch";
+      hash = "sha256-l4rQHYbblEADBXaZIdqTG0sZzH4fEQvYiqhLYNZDMa8=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 06a38b45064e..b3c65dd906d0 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -988,16 +988,6 @@ let
     }
     // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "19") {
       bolt = callPackage ./bolt {
-        patches = lib.optionals (lib.versions.major metadata.release_version == "19") [
-          (fetchpatch {
-            url = "https://github.com/llvm/llvm-project/commit/abc2eae68290c453e1899a94eccc4ed5ea3b69c1.patch";
-            hash = "sha256-oxCxOjhi5BhNBEraWalEwa1rS3Mx9CuQgRVZ2hrbd7M=";
-          })
-          (fetchpatch {
-            url = "https://github.com/llvm/llvm-project/commit/5909979869edca359bcbca74042c2939d900680e.patch";
-            hash = "sha256-l4rQHYbblEADBXaZIdqTG0sZzH4fEQvYiqhLYNZDMa8=";
-          })
-        ];
       };
     }
   );
