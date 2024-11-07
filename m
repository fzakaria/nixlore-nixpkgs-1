From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/81] haskellPackages.diagrams-input: downgrade for Stackage LTS compat
Date: Thu, 07 Nov 2024 16:50:11 +0000
Message-ID: <354270.patch.899146019f28@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270/commits/899146019f2864b205e82d857aab9082b55e172a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml       |  2 ++
 .../haskell-modules/hackage-packages.nix      | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 5a1858868a5c..b3bd7fee1826 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -38,6 +38,8 @@ default-package-overrides:
   - xmonad-contrib < 0.18.1
   # 2024-11-01: no release version of http2/3 supports http-semantics >= 0.3.0 at the moment
   - http-semantics < 0.3.0
+  # 2024-12-23: last version to be compatible with Stackage LTS 22/23 (due to data-default)
+  - diagrams-input < 0.1.4
 
 extra-packages:
   - Cabal == 3.2.*                      # Used for packages needing newer Cabal on ghc 8.6 and 8.8
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d8d60a52cf0a..4a6b92b66905 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -89645,6 +89645,29 @@ self: {
      }) {};
 
   "diagrams-input" = callPackage
+    ({ mkDerivation, attoparsec, base, base64-bytestring, blaze-builder
+     , blaze-markup, bytestring, colour, conduit, conduit-extra
+     , containers, css-text, data-default, diagrams-core, diagrams-lib
+     , digits, either, JuicyPixels, linear, resourcet, semigroups, split
+     , system-filepath, text, transformers, unordered-containers, vector
+     , xml-conduit, xml-types
+     }:
+     mkDerivation {
+       pname = "diagrams-input";
+       version = "0.1.3.1";
+       sha256 = "1xnpgw1dkfa28l03g5cp24khzmb96vv6ws985sxi472ig76ygfwd";
+       libraryHaskellDepends = [
+         attoparsec base base64-bytestring blaze-builder blaze-markup
+         bytestring colour conduit conduit-extra containers css-text
+         data-default diagrams-core diagrams-lib digits either JuicyPixels
+         linear resourcet semigroups split system-filepath text transformers
+         unordered-containers vector xml-conduit xml-types
+       ];
+       description = "Parse raster and SVG files for diagrams";
+       license = lib.licenses.bsd3;
+     }) {};
+
+  "diagrams-input_0_1_4" = callPackage
     ({ mkDerivation, attoparsec, base, base64-bytestring, blaze-builder
      , blaze-markup, bytestring, colour, conduit, conduit-extra
      , containers, css-text, data-default, diagrams-core, diagrams-lib
@@ -89665,6 +89688,7 @@ self: {
        ];
        description = "Parse raster and SVG files for diagrams";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "diagrams-lib" = callPackage
