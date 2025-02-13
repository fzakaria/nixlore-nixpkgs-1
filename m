From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] haskellPackages.attoparsec-varword: fix build
Date: Thu, 13 Feb 2025 21:35:26 +0000
Message-ID: <381864.patch.d25937cace00@nixpkgs.nixlore.dev>
In-Reply-To: <381864@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864/commits/d25937cace0027e885efb7af927c77e30c140367
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine.
---
 pkgs/development/haskell-modules/configuration-common.nix    | 5 +++--
 .../haskell-modules/configuration-hackage2nix/broken.yaml    | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix        | 2 --
 3 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9309ecc9a53e..c1a8ce26c4b5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -318,8 +318,9 @@ self: super: {
   # Too strict bounds on bytestring < 0.12
   superbuffer = doJailbreak super.superbuffer;
 
-  # Needs older QuickCheck version
-  attoparsec-varword = dontCheck super.attoparsec-varword;
+  # Infinite recursion with test enabled.
+  # 2025-02-14: Too strict bounds on attoparsec < 0.14
+  attoparsec-varword = doJailbreak (dontCheck super.attoparsec-varword);
 
   # These packages (and their reverse deps) cannot be built with profiling enabled.
   ghc-heap-view = disableLibraryProfiling super.ghc-heap-view;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index e4ed937ca510..3b17c229299a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -295,7 +295,6 @@ broken-packages:
   - attoparsec-csv # failure in job https://hydra.nixos.org/build/233245402 at 2023-09-02
   - attoparsec-text # failure in job https://hydra.nixos.org/build/233227820 at 2023-09-02
   - attoparsec-trans # failure in job https://hydra.nixos.org/build/233203168 at 2023-09-02
-  - attoparsec-varword # failure in job https://hydra.nixos.org/build/233234240 at 2023-09-02
   - attosplit # failure in job https://hydra.nixos.org/build/233203118 at 2023-09-02
   - Attrac # failure in job https://hydra.nixos.org/build/234459267 at 2023-09-13
   - augeas # failure in job https://hydra.nixos.org/build/233228677 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e4e17ff625bb..dc3ecdc36556 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -42982,8 +42982,6 @@ self: {
        ];
        description = "Variable-length integer decoding for Attoparsec";
        license = lib.licenses.lgpl3Only;
-       hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "attosplit" = callPackage
