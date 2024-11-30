From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] haskell.packages.ghcHEAD: start compiler config for GHC 9.14
Date: Sat, 30 Nov 2024 17:38:10 +0000
Message-ID: <360499.patch.649721fe54a6@nixpkgs.nixlore.dev>
In-Reply-To: <360499@nixpkgs.nixlore.dev>
References: <360499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360499/commits/649721fe54a6a5c41b03ab2ff0d068dc4e34d4c8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c2ca55dd36db44b59c6993840679cbfab9206b9)
---
 .../configuration-ghc-9.14.x.nix              | 61 +++++++++++++++++++
 pkgs/top-level/haskell-packages.nix           |  2 +-
 2 files changed, 62 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
new file mode 100644
index 000000000000..6d45b7041f1b
--- /dev/null
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -0,0 +1,61 @@
+{ pkgs, haskellLib }:
+
+let
+  inherit (pkgs) lib;
+
+in
+
+self: super: {
+  llvmPackages = lib.dontRecurseIntoAttrs self.ghc.llvmPackages;
+
+  # Disable GHC core libraries
+  array = null;
+  base = null;
+  binary = null;
+  bytestring = null;
+  Cabal = null;
+  Cabal-syntax = null;
+  containers = null;
+  deepseq = null;
+  directory = null;
+  exceptions = null;
+  file-io = null;
+  filepath = null;
+  ghc-bignum = null;
+  ghc-boot = null;
+  ghc-boot-th = null;
+  ghc-compact = null;
+  ghc-experimental = null;
+  ghc-heap = null;
+  ghc-internal = null;
+  ghc-platform = null;
+  ghc-prim = null;
+  ghc-toolchain = null;
+  ghci = null;
+  haddock-api = null;
+  haddock-library = null;
+  haskeline = null;
+  hpc = null;
+  integer-gmp = null;
+  mtl = null;
+  os-string = null;
+  parsec = null;
+  pretty = null;
+  process = null;
+  rts = null;
+  semaphore-compat = null;
+  stm = null;
+  system-cxx-std-lib = null;
+  template-haskell = null;
+  # GHC only builds terminfo if it is a native compiler
+  terminfo =
+    if pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform then
+      null
+    else
+      haskellLib.doDistribute self.terminfo_0_4_1_6;
+  text = null;
+  time = null;
+  transformers = null;
+  unix = null;
+  xhtml = null;
+}
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 82f5e9d9d4f0..ececbd86ee3e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -599,7 +599,7 @@ in {
     ghcHEAD = callPackage ../development/haskell-modules {
       buildHaskellPackages = bh.packages.ghcHEAD;
       ghc = bh.compiler.ghcHEAD;
-      compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
+      compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.14.x.nix { };
     };
 
     ghcjs = packages.ghcjs810;
