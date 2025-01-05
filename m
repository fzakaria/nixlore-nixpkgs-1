From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] haskellPackages.primitive: pull in Hackage revisions
Date: Sun, 05 Jan 2025 01:30:33 +0000
Message-ID: <371032.patch.3a456afc66e4@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/3a456afc66e4f17b4a8a5a179eb2cee986fa5d41
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cabal file alteration in the patch only adds a lower bound on
primitive which is a change we don't need necessarily. The hackage
revisions increase the upper bound of bytestring to <0.13 which we need
for e.g. GHC 9.10.1.

Also drop old overrides that are actually obsoleted by this patch and/or
the Hackage revisions.
---
 pkgs/development/haskell-modules/configuration-common.nix    | 5 +++--
 .../development/haskell-modules/configuration-ghc-9.10.x.nix | 1 -
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 -
 3 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index dc160edc3f92..9d1b9e93a7f5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2433,8 +2433,9 @@ self: super: {
   # Fixes build of test suite: not yet released
   primitive-unlifted = appendPatch (fetchpatch {
     url = "https://github.com/haskell-primitive/primitive-unlifted/commit/26922952ef20c4771d857f3e96c9e710cb3c2df9.patch";
-    sha256 = "sha256-Qk/o3bkwcgh/NROSFuWc2hN+VJG1W2E+UEncB+KRTuE=";
-  }) (overrideCabal { editedCabalFile = null; revision = null; } super.primitive-unlifted);
+    sha256 = "0h9xxrv78spqi93l9206398gmsliaz0w6xy37nrvx3daqr1y4big";
+    excludes = [ "*.cabal" ];
+  }) super.primitive-unlifted;
 
   # Support tasty-quickcheck 0.11: https://github.com/nikita-volkov/stm-hamt/pull/9
   stm-hamt = appendPatch (fetchpatch {
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index b00b57aa11a6..3ec280fa3f88 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -101,7 +101,6 @@ self: super: {
   # Test suite issues
   #
   call-stack = dontCheck super.call-stack; # https://github.com/sol/call-stack/issues/19
-  primitive-unlifted = dontCheck super.primitive-unlifted; # doesn't compile with primitive ==0.9.*
   hinotify = pkgs.haskell.lib.dontCheck super.hinotify; # https://github.com/kolmodin/hinotify/issues/38
 
   haskell-language-server = disableCabalFlag "retrie" (disableCabalFlag "hlint" (disableCabalFlag "stylishhaskel" (super.haskell-language-server.override {stylish-haskell = null;retrie = null;apply-refact=null;hlint = null;})));
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 4d3f3f014e14..e89e3bd87f14 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -66,7 +66,6 @@ self: super: {
     name = "release-0.54.2-ghc-9.8.4-patch";
     sha256 = "sha256-Mo65FfP1nh7QTY+oLia22hj4eV2v9hpXlYsrFKljA3E=";
   }) super.hevm;
-  primitive-unlifted = doJailbreak super.primitive-unlifted; # bytestring < 0.12
   hw-prim = doJailbreak super.hw-prim; # doctest < 0.22, ghc-prim < 0.11, hedgehog < 1.4
   HaskellNet-SSL = doJailbreak super.HaskellNet-SSL; # bytestring >=0.9 && <0.12
   saltine = doJailbreak super.saltine; # bytestring  && <0.12, deepseq <1.5, text > 1.2 && <1.3 || >=2.0 && <2.1
