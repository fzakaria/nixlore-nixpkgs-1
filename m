From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] haskell.compiler.ghcjs: match ansi-terminal* to ansi-wl-pprint
Date: Sun, 05 Jan 2025 01:30:22 +0000
Message-ID: <371032.patch.f5ebc8e44266@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/f5ebc8e442667d333bbb24c1bb77aba408fd6958
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghcjs/8.10/common-overrides.nix |  2 ++
 .../configuration-hackage2nix/main.yaml       |  2 ++
 .../haskell-modules/hackage-packages.nix      | 28 +++++++++++++++++++
 3 files changed, 32 insertions(+)

diff --git a/pkgs/development/compilers/ghcjs/8.10/common-overrides.nix b/pkgs/development/compilers/ghcjs/8.10/common-overrides.nix
index 109fa38c14c5..38caf51088e8 100644
--- a/pkgs/development/compilers/ghcjs/8.10/common-overrides.nix
+++ b/pkgs/development/compilers/ghcjs/8.10/common-overrides.nix
@@ -34,6 +34,8 @@ self: super: {
             # Allow transformers-compat >= 0.7
             optparse-applicative = doJailbreak self.optparse-applicative_0_15_1_0;
             ansi-wl-pprint = self.ansi-wl-pprint_0_6_9;
+            ansi-terminal = self.ansi-terminal_1_0_2;
+            ansi-terminal-types = self.ansi-terminal-types_0_11_5;
           }
         )
       );
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index dd29340796ed..7b7a78b7f9fc 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -75,6 +75,8 @@ extra-packages:
   - happy == 1.19.12                    # for ghcjs
   - hashable == 1.4.7.0                 # allows GHC 9.10
   - ansi-wl-pprint >= 0.6 && < 0.7      # 2024-03-23: required for ghcjs
+  - ansi-terminal < 1.1                 # 2025-02-27: required for ghcjs
+  - ansi-terminal-types == 0.11.5       # 2025-02-27: required for ghcjs
   - hlint == 3.4.1                      # 2022-09-21: needed for hls with ghc-lib-parser 9.2
   - hnix-store-core < 0.7               # 2023-12-11: required by hnix-store-remote 0.6
   - hspec < 2.8                         # 2022-04-07: Needed for tasty-hspec 1.1.6
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 76e47e0290ad..376f312d4d38 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -37146,6 +37146,20 @@ self: {
        broken = true;
      }) {};
 
+  "ansi-terminal_1_0_2" = callPackage
+    ({ mkDerivation, ansi-terminal-types, base, colour }:
+     mkDerivation {
+       pname = "ansi-terminal";
+       version = "1.0.2";
+       sha256 = "0d6qm3ph6drim7g81yx46nmgspxsf4nnr2d91fa0fy3cyv5idra6";
+       isLibrary = true;
+       isExecutable = true;
+       libraryHaskellDepends = [ ansi-terminal-types base colour ];
+       description = "Simple ANSI terminal support";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "ansi-terminal" = callPackage
     ({ mkDerivation, ansi-terminal-types, base, colour }:
      mkDerivation {
@@ -37188,6 +37202,20 @@ self: {
        license = lib.licenses.gpl3Only;
      }) {};
 
+  "ansi-terminal-types_0_11_5" = callPackage
+    ({ mkDerivation, base, colour }:
+     mkDerivation {
+       pname = "ansi-terminal-types";
+       version = "0.11.5";
+       sha256 = "1lgxnhnzgk4mwlnh8zdgx8w8pa4q4n140mvd1880acgli41j6yxz";
+       revision = "1";
+       editedCabalFile = "02mhl78kmjfa0h22khcjdaaxyvanv717rb2mi3l0jiawv7gl117p";
+       libraryHaskellDepends = [ base colour ];
+       description = "Types and functions used to represent SGR aspects";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "ansi-terminal-types" = callPackage
     ({ mkDerivation, base, colour }:
      mkDerivation {
