From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/35] haskellPackages.weeder: restrict to < 2.9
Date: Tue, 27 Aug 2024 20:03:22 +0000
Message-ID: <337783.patch.134eef34ebd5@nixpkgs.nixlore.dev>
In-Reply-To: <337783@nixpkgs.nixlore.dev>
References: <337783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337783/commits/134eef34ebd558ac6808b6c3a8084317c1c20849
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.9.0 gives us a test failure and no extra compatibility, so let's wait
for that to sort itself out: https://github.com/ocharles/weeder/issues/176
---
 .../configuration-hackage2nix/main.yaml       |  2 ++
 .../haskell-modules/hackage-packages.nix      | 33 +++++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 02b7ad3de004..bac7d621854b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -34,6 +34,8 @@ default-package-overrides:
   - chs-cabal < 0.1.1.2 # Incompatible with Cabal < 3.12
   # 2024-08-17: Stackage doesn't contain hnix-store-core >= 0.8 yet, so we need to restrict hnix-store-remote
   - hnix-store-remote < 0.7
+  # 2024-08-26: test failure for >= 2.9 https://github.com/ocharles/weeder/issues/176
+  - weeder < 2.9.0
 
 
 extra-packages:
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2688772a0570..4cceafb56bc2 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -139288,6 +139288,7 @@ self: {
        ];
        description = "A class for types that can be converted to a hash value";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hashable_1_5_0_0" = callPackage
@@ -331422,6 +331423,37 @@ self: {
      }) {};
 
   "weeder" = callPackage
+    ({ mkDerivation, aeson, algebraic-graphs, async, base, bytestring
+     , containers, directory, filepath, generic-lens, ghc, hspec, lens
+     , mtl, optparse-applicative, parallel, process, regex-tdfa, text
+     , toml-reader, transformers
+     }:
+     mkDerivation {
+       pname = "weeder";
+       version = "2.8.0";
+       sha256 = "086vni1i0sqy2xva63xdx1ppvwygyn1dav2bykggd6j1jrwi0m5p";
+       isLibrary = true;
+       isExecutable = true;
+       libraryHaskellDepends = [
+         algebraic-graphs async base bytestring containers directory
+         filepath generic-lens ghc lens mtl optparse-applicative parallel
+         regex-tdfa text toml-reader transformers
+       ];
+       executableHaskellDepends = [
+         base bytestring containers directory filepath ghc
+         optparse-applicative transformers
+       ];
+       testHaskellDepends = [
+         aeson algebraic-graphs base containers directory filepath ghc hspec
+         process text toml-reader
+       ];
+       description = "Detect dead code";
+       license = lib.licenses.bsd3;
+       mainProgram = "weeder";
+       maintainers = [ lib.maintainers.maralorn ];
+     }) {};
+
+  "weeder_2_9_0" = callPackage
     ({ mkDerivation, aeson, algebraic-graphs, async, base, bytestring
      , containers, directory, filepath, generic-lens, ghc, Glob
      , hspec-discover, hspec-expectations, lens, mtl
@@ -331448,6 +331480,7 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Detect dead code";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "weeder";
        maintainers = [ lib.maintainers.maralorn ];
      }) {};
