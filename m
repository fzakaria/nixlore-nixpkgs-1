From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fix build
Date: Thu, 28 Dec 2023 13:18:38 +0000
Message-ID: <277326.patch.910829801085@nixpkgs.nixlore.dev>
In-Reply-To: <277326@nixpkgs.nixlore.dev>
References: <277326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277326/commits/910829801085e98d9617be19da13dd916f290973
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |  17 ++++++++++-------
 .../compilers/elm/fetchElmDeps.nix            |   3 +--
 .../compilers/elm/packages/elm.nix            |   9 +++------
 pkgs/development/compilers/elm/registry.dat   | Bin 132822 -> 130280 bytes
 pkgs/development/compilers/elm/update.sh      |   2 +-
 5 files changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 444334306956..c28a231760e4 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -7,7 +7,7 @@
 let
   fetchElmDeps = pkgs.callPackage ./fetchElmDeps.nix { };
 
-  # Haskell packages that require ghc 9.2
+  # Haskell packages that require ghc 9.6
   hs96Pkgs = self: pkgs.haskell.packages.ghc96.override {
     overrides = self: super: with pkgs.haskell.lib.compose; with lib;
     let elmPkgs = rec {
@@ -34,14 +34,15 @@ let
       inherit fetchElmDeps;
       elmVersion = elmPkgs.elm.version;
     };
-    in {
+    in elmPkgs // {
       inherit elmPkgs;
     };
   };
 
+  # Haskell packages that require ghc 8.10
   hs810Pkgs = self: pkgs.haskell.packages.ghc810.override {
     overrides = self: super: with pkgs.haskell.lib.compose; with lib;
-    let elmPkgs = {
+    let elmPkgs = rec {
       elmi-to-json = justStaticExecutables (overrideCabal (drv: {
         prePatch = ''
           substituteInPlace package.yaml --replace "- -Werror" ""
@@ -59,15 +60,17 @@ let
         prePatch = ''
           sed "s/desc <-.*/let desc = \"${drv.version}\"/g" Setup.hs --in-place
         '';
+        jailbreak = true;
         # Tests are failing because of missing instances for Eq and Show type classes
         doCheck = false;
-        jailbreak = true;
 
         description = "Instrument Elm code as a preprocessing step for elm-coverage";
         homepage = "https://github.com/zwilias/elm-instrument";
         license = licenses.bsd3;
         maintainers = [ maintainers.turbomack ];
       }) (self.callPackage ./packages/elm-instrument.nix {}));
+
+      elmVersion = elmPkgs.elm.version;
     };
     in elmPkgs // {
       inherit elmPkgs;
@@ -89,7 +92,7 @@ let
   # Haskell packages that require ghc 9.2
   hs92Pkgs = self: pkgs.haskell.packages.ghc92.override {
     overrides = self: super: with pkgs.haskell.lib.compose; with lib;
-    let elmPkgs = {
+    let elmPkgs = rec {
       /*
       The elm-format expression is updated via a script in the https://github.com/avh4/elm-format repo:
       `package/nix/build.sh`
@@ -138,7 +141,7 @@ in lib.makeScope pkgs.newScope (self: with self; {
         `patchNpmElm` function also defined in `packages/lib.nix`.
   */
   elmLib = let
-    hsElmPkgs = hs96Pkgs self;
+    hsElmPkgs = hs810Pkgs self;
   in import ./packages/lib.nix {
     inherit lib;
     inherit (pkgs) writeScriptBin stdenv;
@@ -150,7 +153,7 @@ in lib.makeScope pkgs.newScope (self: with self; {
   elm-test-rs = callPackage ./packages/elm-test-rs.nix { };
 
   elm-test = callPackage ./packages/elm-test.nix { };
-} // (hs96Pkgs self).elmPkgs // (hs810Pkgs self).elmPkgs // (hs92Pkgs self).elmPkgs // (with elmLib; with (hs810Pkgs self).elmPkgs; {
+} // (hs96Pkgs self).elmPkgs // (hs92Pkgs self).elmPkgs // (hs810Pkgs self).elmPkgs // (with elmLib; with (hs96Pkgs self).elmPkgs; {
   elm-verify-examples = let
     patched = patchBinwrap [elmi-to-json] nodePkgs.elm-verify-examples // {
     meta = with lib; nodePkgs.elm-verify-examples.meta // {
diff --git a/pkgs/development/compilers/elm/fetchElmDeps.nix b/pkgs/development/compilers/elm/fetchElmDeps.nix
index 05dffaa9e2eb..9715bfbe037d 100644
--- a/pkgs/development/compilers/elm/fetchElmDeps.nix
+++ b/pkgs/development/compilers/elm/fetchElmDeps.nix
@@ -3,8 +3,7 @@
 {elmPackages, registryDat, elmVersion}:
 
 let
-  makeDotElm = import ./makeDotElm.nix {inherit stdenv lib fetchurl registryDat;};
-
+  makeDotElm = import ./makeDotElm.nix { inherit stdenv lib fetchurl registryDat; };
 in
 ''
   export ELM_HOME=`pwd`/.elm
diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
index 5b877e8a6a76..1071d50a84c9 100644
--- a/pkgs/development/compilers/elm/packages/elm.nix
+++ b/pkgs/development/compilers/elm/packages/elm.nix
@@ -8,15 +8,12 @@
 }:
 mkDerivation {
   pname = "elm";
-  # We're building binaries from commit that npm installer is using since
-  # November 1st release called 0.19.1-6.
-  # These binaries are built with newer ghc version and also support Aarch64 for Linux and Darwin.
-  # Upstream git tag for 0.19.1 is still pointing to original commit from 2019.
-  version = "0.19.1-6";
+  version = "0.19.1";
   src = fetchgit {
     url = "https://github.com/elm/compiler";
+    sha256 = "1h9jhwlv1pqqna5s09vd72arwhhjn0dlhv0w9xx5771x0xryxxg8";
     rev = "2f6dd29258e880dbb7effd57a829a0470d8da48b";
-    sha256 = "sha256-6PXucwc9nFN6TxxsSBuwEkKelThtJ6CLshjfsCmHMsE=";
+    fetchSubmodules = true;
   };
   isLibrary = false;
   isExecutable = true;
diff --git a/pkgs/development/compilers/elm/registry.dat b/pkgs/development/compilers/elm/registry.dat
index 248a1503a3c0014142da7e620ab304cbe4a1a35e..a1c3b2f71c3e8dfd0bbb91ced769308f2b6297b7 100644
GIT binary patch
delta 15767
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

delta 18169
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

diff --git a/pkgs/development/compilers/elm/update.sh b/pkgs/development/compilers/elm/update.sh
index c2500b462adf..60ddacb3108a 100755
--- a/pkgs/development/compilers/elm/update.sh
+++ b/pkgs/development/compilers/elm/update.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -p cabal2nix elm2nix -i bash ../../..
 
-cabal2nix https://github.com/elm/compiler --revision c9aefb6230f5e0bda03205ab0499f6e4af924495 > packages/elm.nix
+cabal2nix https://github.com/elm/compiler --revision 2f6dd29258e880dbb7effd57a829a0470d8da48b > packages/elm.nix
 echo "need to manually copy registry.dat from an existing elm project"
 #elm2nix snapshot > registry.dat
 pushd "$(nix-build -A elmPackages.elm.src --no-out-link ../../../..)/reactor"
