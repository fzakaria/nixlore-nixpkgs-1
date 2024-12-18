From: "Peter Waller" <p@pwaller.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.tblgen: Fix 12/13/14 build
Date: Wed, 18 Dec 2024 22:27:21 +0000
Message-ID: <366355.patch.3fdf224de26f@nixpkgs.nixlore.dev>
In-Reply-To: <366355@nixpkgs.nixlore.dev>
References: <366355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366355/commits/3fdf224de26f559324cde0e0d38f0475fdb03359
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original tblgen split landed before I was quite ready for it, so
older versions of clang had not been tested.

Reinstate them here.

* Apply patches from LLVM (aside for those from polly, because the
  source tree is not present)
* Apply the clang/gnu-install-dirs.patch patch to the clang tree.
* Bracket the build targets with appropriate version checks so we don't
  try to build non-existent things.
* Bracket mlir-tblgen with >=16 to mirror the rest of mlir support.

Signed-off-by: Peter Waller <p@pwaller.net>
---
 .../compilers/llvm/common/default.nix         | 12 +++++-
 .../compilers/llvm/common/tblgen.nix          | 42 ++++++++++++++-----
 2 files changed, 43 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 227f8db5f652..c56a8fee1476 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -515,7 +515,17 @@ let
       # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*
       llvm = tools.libllvm;
 
-      tblgen = callPackage ./tblgen.nix { };
+      tblgen = callPackage ./tblgen.nix {
+        patches = builtins.filter
+          # Crude method to drop polly patches if present, they're not needed for tblgen.
+          (p: (!lib.hasInfix "-polly" p)) tools.libllvm.patches;
+        clangPatches = [
+          # Would take tools.libclang.patches, but this introduces a cycle due
+          # to replacements depending on the llvm outpath (e.g. the LLVMgold patch).
+          # So take the only patch known to be necessary.
+          (metadata.getVersionFile "clang/gnu-install-dirs.patch")
+        ];
+      };
 
       libclang = callPackage ./clang {
         patches =
diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index fe213e00b847..49cbcb0af2ca 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -12,6 +12,7 @@
   src ? null,
   stdenv,
   version,
+  clangPatches,
 }:
 
 let
@@ -60,6 +61,17 @@ let
     src = src';
     sourceRoot = "${src.name}/llvm";
 
+    postPatch = ''
+      (
+        cd ../clang
+        chmod u+rwX -R .
+        for p in ${toString clangPatches}
+        do
+          patch -p1 < $p
+        done
+      )
+    '';
+
     nativeBuildInputs = [
       cmake
       ninja
@@ -69,12 +81,16 @@ let
     cmakeFlags = [
       # Projects with tablegen-like tools.
       "-DLLVM_ENABLE_PROJECTS=${
-        lib.concatStringsSep ";" [
-          "llvm"
-          "clang"
-          "clang-tools-extra"
-          "mlir"
-        ]
+        lib.concatStringsSep ";" (
+          [
+            "llvm"
+            "clang"
+            "clang-tools-extra"
+          ]
+          ++ lib.optionals (lib.versionAtLeast release_version "16") [
+            "mlir"
+          ]
+        )
       }"
     ] ++ devExtraCmakeFlags;
 
@@ -82,13 +98,19 @@ let
     ninjaFlags =
       [
         "clang-tblgen"
-        "clang-tidy-confusable-chars-gen"
         "llvm-tblgen"
+      ]
+      ++ lib.optionals (lib.versionAtLeast release_version "15") [
+        "clang-tidy-confusable-chars-gen"
+      ]
+      ++ lib.optionals (lib.versionAtLeast release_version "16") [
         "mlir-tblgen"
       ]
-      ++ lib.optionals (lib.versionOlder release_version "20") [
-        "clang-pseudo-gen" # Removed in LLVM 20 @ ed8f78827895050442f544edef2933a60d4a7935.
-      ];
+      ++
+        lib.optionals ((lib.versionAtLeast release_version "15") && (lib.versionOlder release_version "20"))
+          [
+            "clang-pseudo-gen" # Removed in LLVM 20 @ ed8f78827895050442f544edef2933a60d4a7935.
+          ];
 
     installPhase = ''
       mkdir -p $out
