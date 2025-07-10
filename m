From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/87] haskell.compiler: (make-native-bignum) sort cond patches by version
Date: Thu, 10 Jul 2025 21:34:51 +0000
Message-ID: <424162.patch.a9be46bf73a9@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/a9be46bf73a9878b039254f5980bbe9265715e1a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghc/common-make-native-bignum.nix         | 69 +++++++++----------
 1 file changed, 34 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index c47a710cc906..b4916ff57a7c 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -345,23 +345,14 @@ stdenv.mkDerivation (
           ]
       )
 
-      # fix hyperlinked haddock sources: https://github.com/haskell/haddock/pull/1482
-      ++ lib.optionals (lib.versionOlder version "9.4") [
+      ++ lib.optionals (lib.versionAtLeast version "9.2") [
+        # Don't generate code that doesn't compile when --enable-relocatable is passed to Setup.hs
+        # Can be removed if the Cabal library included with ghc backports the linked fix
         (fetchpatch {
-          url = "https://patch-diff.githubusercontent.com/raw/haskell/haddock/pull/1482.patch";
-          sha256 = "sha256-8w8QUCsODaTvknCDGgTfFNZa8ZmvIKaKS+2ZJZ9foYk=";
-          extraPrefix = "utils/haddock/";
+          url = "https://github.com/haskell/cabal/commit/6c796218c92f93c95e94d5ec2d077f6956f68e98.patch";
           stripLen = 1;
-        })
-      ]
-
-      ++ lib.optionals (lib.versionOlder version "9.4.6") [
-        # Fix docs build with sphinx >= 6.0
-        # https://gitlab.haskell.org/ghc/ghc/-/issues/22766
-        (fetchpatch {
-          name = "ghc-docs-sphinx-6.0.patch";
-          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/10e94a556b4f90769b7fd718b9790d58ae566600.patch";
-          sha256 = "0kmhfamr16w8gch0lgln2912r8aryjky1hfcda3jkcwa5cdzgjdv";
+          extraPrefix = "libraries/Cabal/";
+          sha256 = "sha256-yRQ6YmMiwBwiYseC5BsrEtDgFbWvst+maGgDtdD0vAY=";
         })
       ]
 
@@ -376,14 +367,36 @@ stdenv.mkDerivation (
         })
       ]
 
-      ++ lib.optionals (lib.versionAtLeast version "9.2") [
-        # Don't generate code that doesn't compile when --enable-relocatable is passed to Setup.hs
-        # Can be removed if the Cabal library included with ghc backports the linked fix
+      # fix hyperlinked haddock sources: https://github.com/haskell/haddock/pull/1482
+      ++ lib.optionals (lib.versionOlder version "9.4") [
         (fetchpatch {
-          url = "https://github.com/haskell/cabal/commit/6c796218c92f93c95e94d5ec2d077f6956f68e98.patch";
+          url = "https://patch-diff.githubusercontent.com/raw/haskell/haddock/pull/1482.patch";
+          sha256 = "sha256-8w8QUCsODaTvknCDGgTfFNZa8ZmvIKaKS+2ZJZ9foYk=";
+          extraPrefix = "utils/haddock/";
           stripLen = 1;
-          extraPrefix = "libraries/Cabal/";
-          sha256 = "sha256-yRQ6YmMiwBwiYseC5BsrEtDgFbWvst+maGgDtdD0vAY=";
+        })
+      ]
+
+      # Fixes stack overrun in rts which crashes an process whenever
+      # freeHaskellFunPtr is called with nixpkgs' hardening flags.
+      # https://gitlab.haskell.org/ghc/ghc/-/issues/25485
+      # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13599
+      # TODO: patch doesn't apply for < 9.4, but may still be necessary?
+      ++ lib.optionals (lib.versionAtLeast version "9.4") [
+        (fetchpatch {
+          name = "ghc-rts-adjustor-fix-i386-stack-overrun.patch";
+          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/39bb6e583d64738db51441a556d499aa93a4fc4a.patch";
+          sha256 = "0w5fx413z924bi2irsy1l4xapxxhrq158b5gn6jzrbsmhvmpirs0";
+        })
+      ]
+
+      ++ lib.optionals (lib.versionOlder version "9.4.6") [
+        # Fix docs build with sphinx >= 6.0
+        # https://gitlab.haskell.org/ghc/ghc/-/issues/22766
+        (fetchpatch {
+          name = "ghc-docs-sphinx-6.0.patch";
+          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/10e94a556b4f90769b7fd718b9790d58ae566600.patch";
+          sha256 = "0kmhfamr16w8gch0lgln2912r8aryjky1hfcda3jkcwa5cdzgjdv";
         })
       ]
 
@@ -406,22 +419,8 @@ stdenv.mkDerivation (
           else
             ./Cabal-3.2-3.4-paths-fix-cycle-aarch64-darwin.patch
         )
-      ]
-
-      # Fixes stack overrun in rts which crashes an process whenever
-      # freeHaskellFunPtr is called with nixpkgs' hardening flags.
-      # https://gitlab.haskell.org/ghc/ghc/-/issues/25485
-      # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13599
-      # TODO: patch doesn't apply for < 9.4, but may still be necessary?
-      ++ lib.optionals (lib.versionAtLeast version "9.4") [
-        (fetchpatch {
-          name = "ghc-rts-adjustor-fix-i386-stack-overrun.patch";
-          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/39bb6e583d64738db51441a556d499aa93a4fc4a.patch";
-          sha256 = "0w5fx413z924bi2irsy1l4xapxxhrq158b5gn6jzrbsmhvmpirs0";
-        })
       ];
 
-
     postPatch = "patchShebangs .";
 
     # GHC needs the locale configured during the Haddock phase.
