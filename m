From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] haskellPackages.tlex-core: mark as broken
Date: Wed, 09 Apr 2025 19:22:46 +0000
Message-ID: <397451.patch.f6090b2ecda9@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/f6090b2ecda9aa87a8e270c67a8a4663d04c0ed1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No patches available.
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml   | 1 +
 .../configuration-hackage2nix/transitive-broken.yaml        | 4 ++++
 pkgs/development/haskell-modules/hackage-packages.nix       | 6 ++++++
 3 files changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index a1e0610d11cc..2b2c1f1e7ed0 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -5851,6 +5851,7 @@ broken-packages:
   - Titim # failure in job https://hydra.nixos.org/build/233196143 at 2023-09-02
   - tkhs # failure in job https://hydra.nixos.org/build/233216589 at 2023-09-02
   - tkyprof # failure in job https://hydra.nixos.org/build/233205547 at 2023-09-02
+  - tlex-core # failure in job https://hydra.nixos.org/build/294586136 at 2025-04-09
   - tls-debug # failure in job https://hydra.nixos.org/build/233228426 at 2023-09-02
   - TLT # failure in job https://hydra.nixos.org/build/233193495 at 2023-09-02
   - tmp-postgres # failure in job https://hydra.nixos.org/build/252731301 at 2024-03-16
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 94ced3a94c0b..a661be47f736 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -3441,6 +3441,10 @@ dont-distribute-packages:
  - tip-haskell-frontend
  - tip-lib
  - titan
+ - tlex
+ - tlex-debug
+ - tlex-encoding
+ - tlex-th
  - tls-extra
  - tn
  - to-string-instances
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d41ec2baf8f0..5507afb15be8 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -668985,6 +668985,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "A lexer generator";
       license = "(Apache-2.0 OR MPL-2.0)";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -669038,6 +669039,8 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "A lexer generator";
       license = "(Apache-2.0 OR MPL-2.0)";
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -669088,6 +669091,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Debug utilities for Tlex";
       license = "(Apache-2.0 OR MPL-2.0)";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -669138,6 +669142,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Encoding plugin for Tlex";
       license = "(Apache-2.0 OR MPL-2.0)";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -669194,6 +669199,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "TemplateHaskell plugin for Tlex";
       license = "(Apache-2.0 OR MPL-2.0)";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
