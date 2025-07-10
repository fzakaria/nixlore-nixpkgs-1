From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/87] haskellPackages.llvm-ffi: pin to 20.*
Date: Thu, 10 Jul 2025 21:34:30 +0000
Message-ID: <424162.patch.a39fb3bf7d6a@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/a39fb3bf7d6a73c6d3792facee3d11c0dbe877db
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm-ffi == 21.* already supports LLVM >= 21 which hasn't been released
yet. Since llvmPackages_git isn't tested on Hydra, we can't really
verify whether the FFI bindings would work.

The best option seems to use the latest released version and add a small
warning reminding us to bump llvm-ffi when the next LLVM version gets
released.
---
 .../configuration-hackage2nix/main.yaml       |  2 ++
 .../haskell-modules/configuration-nix.nix     | 21 ++++++++++++----
 .../haskell-modules/hackage-packages.nix      | 25 +++++++++++++++++++
 3 files changed, 43 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 15bf59c518c3..732ff62231c3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -37,6 +37,8 @@ default-package-overrides:
   - hsc3 < 0.21
   # 2024-12-31: last version that's compatible with GHC < 9.9
   - htree < 0.2.0.0
+  # 2025-07-10: use latest released version of LLVM
+  - llvm-ffi == 20.*
   # 2025-06-11: last version that supports pandoc == 3.6.* which is prescribed by LTS 23
   - pandoc-crossref < 0.3.20
 # keep-sorted end
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 077739076cc3..15a076fdca78 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -505,11 +505,22 @@ builtins.intersectAttrs super {
   # can't use pkg-config (LLVM has no official .pc files), we need to pass the
   # `dev` and `lib` output in, or Cabal will have trouble finding the library.
   # Since it looks a bit neater having it in a list, we circumvent the singular
-  # LLVM input here.
-  llvm-ffi = addBuildDepends [
-    pkgs.llvmPackages_16.llvm.lib
-    pkgs.llvmPackages_16.llvm.dev
-  ] super.llvm-ffi;
+  # LLVM input that llvm-ffi declares.
+  llvm-ffi =
+    let
+      matchingLlvmVersion = lib.strings.toInt (lib.versions.major super.llvm-ffi.version);
+      nextLlvmVersion = matchingLlvmVersion + 1;
+    in
+    lib.warnIf (pkgs ? "llvmPackages_${toString nextLlvmVersion}")
+      # This package can be updated by changing the version constraint in
+      # configuration-hackage2nix/main.yaml and regenerating the haskellPackages set.
+      "haskellPackages.llvm-ffi: LLVM ${toString nextLlvmVersion} is available in Nixpkgs, consider updating."
+      addBuildDepends
+      [
+        pkgs."llvmPackages_${toString matchingLlvmVersion}".llvm.lib
+        pkgs."llvmPackages_${toString matchingLlvmVersion}".llvm.dev
+      ]
+      super.llvm-ffi;
 
   # Needs help finding LLVM.
   spaceprobe = addBuildTool self.buildHaskellPackages.llvmPackages.llvm super.spaceprobe;
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 516491e31628..9cf9cbfe6ba0 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -425897,6 +425897,30 @@ self: {
   ) { };
 
   "llvm-ffi" = callPackage (
+    {
+      mkDerivation,
+      base,
+      enumset,
+      LLVM,
+    }:
+    mkDerivation {
+      pname = "llvm-ffi";
+      version = "20.0";
+      sha256 = "1vd9rzqq9fcml9zgrxrvplcgxd925xyy7ixprcxb8j4vc0a8hgzc";
+      isLibrary = true;
+      isExecutable = true;
+      libraryHaskellDepends = [
+        base
+        enumset
+      ];
+      librarySystemDepends = [ LLVM ];
+      description = "FFI bindings to the LLVM compiler toolkit";
+      license = lib.licenses.bsd3;
+      maintainers = [ lib.maintainers.thielema ];
+    }
+  ) { LLVM = null; };
+
+  "llvm-ffi_21_0" = callPackage (
     {
       mkDerivation,
       base,
@@ -425916,6 +425940,7 @@ self: {
       librarySystemDepends = [ LLVM-21git ];
       description = "FFI bindings to the LLVM compiler toolkit";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.thielema ];
     }
   ) { LLVM-21git = null; };
