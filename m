From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejus@jakstys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbreak hopenpgp-tools
Date: Mon, 18 Dec 2023 15:15:46 +0000
Message-ID: <275209.patch.af68d108326f@nixpkgs.nixlore.dev>
In-Reply-To: <275209@nixpkgs.nixlore.dev>
References: <275209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275209/commits/af68d108326f3a25a856a18756e43b63aa0e8cfc
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs https://github.com/drduh/YubiKey-Guide/issues/370
Refs https://github.com/drduh/YubiKey-Guide/issues/406
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml    | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix        | 5 ++---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 27db7e3c351d..b15c0624df39 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2496,7 +2496,6 @@ broken-packages:
   - hopencc # failure in job https://hydra.nixos.org/build/233192954 at 2023-09-02
   - hopencl # failure in job https://hydra.nixos.org/build/233249443 at 2023-09-02
   - HOpenCV # failure in job https://hydra.nixos.org/build/233255422 at 2023-09-02
-  - hopenpgp-tools # failure in job https://hydra.nixos.org/build/233259304 at 2023-09-02
   - hopfield # failure in job https://hydra.nixos.org/build/233598214 at 2023-09-02
   - hoppy-generator # failure in job https://hydra.nixos.org/build/233240608 at 2023-09-02
   - hops # failure in job https://hydra.nixos.org/build/233207172 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index acd673beb812..3f3474373963 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -152319,7 +152319,7 @@ self: {
      , containers, cryptonite, directory, errors, fgl, graphviz, happy
      , hOpenPGP, http-client, http-client-tls, http-types, ixset-typed
      , lens, memory, monad-loops, mtl, openpgp-asciiarmor
-     , optparse-applicative, prettyprinter, prettyprinter-ansi-terminal
+     , optparse-applicative_0_18_1_0, prettyprinter, prettyprinter-ansi-terminal
      , resourcet, text, time, time-locale-compat, transformers
      , unordered-containers, vector, yaml
      }:
@@ -152334,7 +152334,7 @@ self: {
          conduit conduit-extra containers cryptonite directory errors fgl
          graphviz hOpenPGP http-client http-client-tls http-types
          ixset-typed lens memory monad-loops mtl openpgp-asciiarmor
-         optparse-applicative prettyprinter prettyprinter-ansi-terminal
+         optparse-applicative_0_18_1_0 prettyprinter prettyprinter-ansi-terminal
          resourcet text time time-locale-compat transformers
          unordered-containers vector yaml
        ];
@@ -152342,7 +152342,6 @@ self: {
        description = "hOpenPGP-based command-line tools";
        license = lib.licenses.agpl3Plus;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "hopenssl" = callPackage
