From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] haskellPackages.tuple-morph: mark as broken
Date: Mon, 14 Apr 2025 18:35:04 +0000
Message-ID: <398636.patch.10b8bc163b21@nixpkgs.nixlore.dev>
In-Reply-To: <398636@nixpkgs.nixlore.dev>
References: <398636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398636/commits/10b8bc163b216ec2dce31bb00819a1f3dfe11e51
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained since 2014 and not building with GHC 9.8 anymore.
---
 .../configuration-hackage2nix/broken.yaml                | 1 +
 .../configuration-hackage2nix/transitive-broken.yaml     | 7 +++++++
 pkgs/development/haskell-modules/hackage-packages.nix    | 9 +++++++++
 3 files changed, 17 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 2acfcbdc7a54..a4748e9db1dd 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -5949,6 +5949,7 @@ broken-packages:
   - tuntap # failure in job https://hydra.nixos.org/build/233199575 at 2023-09-02
   - tuple-append-instances # failure in job https://hydra.nixos.org/build/233256201 at 2023-09-02
   - tuple-fields # failure in job https://hydra.nixos.org/build/252721117 at 2024-03-16
+  - tuple-morph # failure in job https://hydra.nixos.org/build/294628958 at 2025-04-10
   - tupleinstances # failure in job https://hydra.nixos.org/build/233208004 at 2023-09-02
   - tuple-lenses # failure in job https://hydra.nixos.org/build/233239309 at 2023-09-02
   - turing-machines # failure in job https://hydra.nixos.org/build/233195604 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 1f679a591c76..d4158e4e57e4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -3105,6 +3105,7 @@ dont-distribute-packages:
  - selenium-server
  - semantic-source
  - semantic-version
+ - semi-iso
  - semialign-extras
  - semiring
  - semiring-num
@@ -3375,6 +3376,12 @@ dont-distribute-packages:
  - symmetry-operations-symbols
  - synapse
  - syncthing-hs
+ - syntax
+ - syntax-attoparsec
+ - syntax-example
+ - syntax-example-json
+ - syntax-pretty
+ - syntax-printer
  - syntaxnet-haskell
  - sys-process
  - systemstats
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 79f5d4c5438c..6246a0f5bc74 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -586625,6 +586625,7 @@ self: {
       ];
       description = "Weakened partial isomorphisms, reversible computations";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -644691,6 +644692,7 @@ self: {
       ];
       description = "Reversible parsing and pretty-printing";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -644722,6 +644724,7 @@ self: {
       ];
       description = "Syntax instances for Attoparsec";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -644757,6 +644760,7 @@ self: {
       ];
       description = "Example application using syntax, a library for abstract syntax descriptions";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "syntax-example";
     }
   ) { };
@@ -644795,6 +644799,7 @@ self: {
       ];
       description = "Example JSON parser/pretty-printer";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "syntax-example-json";
     }
   ) { };
@@ -644823,6 +644828,7 @@ self: {
       ];
       description = "Syntax instance for pretty, the pretty printing library";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -644856,6 +644862,7 @@ self: {
       ];
       description = "Text and ByteString printers for 'syntax'";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -678642,6 +678649,8 @@ self: {
       ];
       description = "Morph between tuples, or convert them from and to HLists";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
