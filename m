From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc/hadrian: Respect patches
Date: Wed, 24 Jan 2024 01:47:22 +0000
Message-ID: <283364.patch.17cbd62a7172@nixpkgs.nixlore.dev>
In-Reply-To: <283364@nixpkgs.nixlore.dev>
References: <283364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283364/commits/17cbd62a717254999c9bc2a1368008f04a0c6360
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix        | 6 +++++-
 .../haskell/hadrian/disable-hyperlinked-source.patch     | 4 ++--
 pkgs/development/tools/haskell/hadrian/hadrian.nix       | 9 ++++-----
 pkgs/development/tools/haskell/hadrian/make-hadrian.nix  | 3 ++-
 4 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index f4d2a279a678..5e9525049751 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -148,11 +148,15 @@
     inherit rev;
   })
 
+  # Patches applied to both GHC and Hadrian.
+, patches ? []
+
   # GHC's build system hadrian built from the GHC-to-build's source tree
   # using our bootstrap GHC.
 , hadrian ? import ../../tools/haskell/hadrian/make-hadrian.nix { inherit bootPkgs lib; } {
     ghcSrc = ghcSrc;
     ghcVersion = version;
+    inherit patches;
     userSettings = hadrianUserSettings;
     # Disable haddock generating pretty source listings to stay under 3GB on aarch64-linux
     enableHyperlinkedSource =
@@ -277,7 +281,7 @@ stdenv.mkDerivation ({
     # elimination on aarch64-darwin. (see
     # https://github.com/NixOS/nixpkgs/issues/140774 for details).
     ./Cabal-at-least-3.6-paths-fix-cycle-aarch64-darwin.patch
-  ];
+  ] ++ patches;
 
   postPatch = ''
     patchShebangs --build .
diff --git a/pkgs/development/tools/haskell/hadrian/disable-hyperlinked-source.patch b/pkgs/development/tools/haskell/hadrian/disable-hyperlinked-source.patch
index 72010f85cddc..103871bb65e1 100644
--- a/pkgs/development/tools/haskell/hadrian/disable-hyperlinked-source.patch
+++ b/pkgs/development/tools/haskell/hadrian/disable-hyperlinked-source.patch
@@ -1,7 +1,7 @@
 diff --git a/hadrian/src/Settings/Builders/Haddock.hs b/hadrian/src/Settings/Builders/Haddock.hs
 index 902b2f85e2..429a441c3b 100644
---- a/src/Settings/Builders/Haddock.hs
-+++ b/src/Settings/Builders/Haddock.hs
+--- a/hadrian/src/Settings/Builders/Haddock.hs
++++ b/hadrian/src/Settings/Builders/Haddock.hs
 @@ -57,7 +57,6 @@ haddockBuilderArgs = mconcat
              , arg $ "--odir=" ++ takeDirectory output
              , arg $ "--dump-interface=" ++ output
diff --git a/pkgs/development/tools/haskell/hadrian/hadrian.nix b/pkgs/development/tools/haskell/hadrian/hadrian.nix
index 1be21d6f4519..68587550419e 100644
--- a/pkgs/development/tools/haskell/hadrian/hadrian.nix
+++ b/pkgs/development/tools/haskell/hadrian/hadrian.nix
@@ -9,6 +9,7 @@
   # GHC source tree to build hadrian from
 , ghcSrc
 , ghcVersion
+, patches ? []
   # Customization
 , userSettings ? null
 , enableHyperlinkedSource
@@ -18,15 +19,13 @@ mkDerivation {
   pname = "hadrian";
   version = ghcVersion;
   src = ghcSrc;
-  postUnpack = ''
-    sourceRoot="$sourceRoot/hadrian"
-  '';
-  patches = lib.optionals (!enableHyperlinkedSource) [
+  patches = patches ++ lib.optionals (!enableHyperlinkedSource) [
     ./disable-hyperlinked-source.patch
   ];
   # Overwrite UserSettings.hs with a provided custom one
   postPatch = lib.optionalString (userSettings != null) ''
-    install -m644 "${writeText "UserSettings.hs" userSettings}" src/UserSettings.hs
+    install -m644 "${writeText "UserSettings.hs" userSettings}" hadrian/src/UserSettings.hs
+    cd hadrian
   '';
   configureFlags = [
     # avoid QuickCheck dep which needs shared libs / TH
diff --git a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
index 6aa30cb9e60c..8bcc1d0d83b9 100644
--- a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
+++ b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
@@ -29,6 +29,7 @@
   # These are passed on to the actual package expressions.
   ghcSrc
 , ghcVersion
+, patches
   # Contents of a non-default UserSettings.hs to use when building hadrian, if any.
   # Should be a string or null.
 , userSettings ? null
@@ -50,7 +51,7 @@ let
 in
 
 callPackage' ./hadrian.nix ({
-  inherit userSettings enableHyperlinkedSource;
+  inherit userSettings enableHyperlinkedSource patches;
 } // lib.optionalAttrs (lib.versionAtLeast ghcVersion "9.9") {
   # Starting with GHC 9.9 development, additional in tree packages are required
   # to build hadrian. (Hackage-released conditional dependencies are handled
