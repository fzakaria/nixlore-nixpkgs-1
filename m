From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.llvm-ffi: dynamically pick LLVM version
Date: Thu, 04 Jan 2024 11:20:51 +0000
Message-ID: <278678.patch.385ebe3e7018@nixpkgs.nixlore.dev>
In-Reply-To: <278678@nixpkgs.nixlore.dev>
References: <278678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278678/commits/385ebe3e7018263b496cc13ddd9e6f97867e7e95
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-nix.nix       | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 7a5666fcfb0d..cd889d1c5c22 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -489,15 +489,18 @@ self: super: builtins.intersectAttrs super {
   # requires llvm 9 specifically https://github.com/llvm-hs/llvm-hs/#building-from-source
   llvm-hs = super.llvm-hs.override { llvm-config = pkgs.llvm_9; };
 
-  # llvm-ffi needs a specific version of LLVM which we hard code here. Since we
-  # can't use pkg-config (LLVM has no official .pc files), we need to pass the
-  # `dev` and `lib` output in, or Cabal will have trouble finding the library.
-  # Since it looks a bit neater having it in a list, we circumvent the singular
-  # LLVM input here.
+  # llvm-ffi's major version matches the most recent LLVM version it supports.
+  # Nixpkgs currently tries to use a very up to date LLVM version, so this works
+  # out well (as of writing this, 2024-01-04, LLVM 16 is used by Nixpkgs and
+  # llvm-ffi). Since we need to pass in multiple outputs of LLVM, so Cabal finds
+  # LLVM, using the singular input would be ugly.
   llvm-ffi =
+    let
+      majorLlvm = lib.versions.major super.llvm-ffi.version;
+    in
     addBuildDepends [
-      pkgs.llvmPackages_16.llvm.lib
-      pkgs.llvmPackages_16.llvm.dev
+      pkgs."llvmPackages_${majorLlvm}".llvm.lib
+      pkgs."llvmPackages_${majorLlvm}".llvm.dev
     ] (super.llvm-ffi.override { LLVM = null; });
 
   # Needs help finding LLVM.
