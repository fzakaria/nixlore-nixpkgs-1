From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] haskell.packages.ghc96.ghc-exactprint: use 1.7.1.0
Date: Sun, 05 Jan 2025 01:31:15 +0000
Message-ID: <371032.patch.f61f5fec6e55@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/f61f5fec6e55be07c9647c8189af943e957c00ff
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.6.x.nix               |  3 +++
 .../configuration-hackage2nix/main.yaml       |  1 +
 .../haskell-modules/hackage-packages.nix      | 26 +++++++++++++++++++
 3 files changed, 30 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 0d677b226f6b..5e1077e914a5 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -195,6 +195,9 @@ self: super:
     ;
 
   singletons-base = dontCheck super.singletons-base;
+
+  # A given major version of ghc-exactprint only supports one version of GHC.
+  ghc-exactprint = addBuildDepend self.extra super.ghc-exactprint_1_7_1_0;
 }
 # super.ghc is required to break infinite recursion as Nix is strict in the attrNames
 //
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 7b7a78b7f9fc..b150bb0fc185 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -61,6 +61,7 @@ extra-packages:
   - ghc-exactprint == 0.6.*             # 2022-12-12: needed for GHC < 9.2
   - ghc-exactprint == 1.5.*             # 2023-03-30: needed for GHC == 9.2
   - ghc-exactprint == 1.6.*             # 2023-03-30: needed for GHC == 9.4
+  - ghc-exactprint == 1.7.*             # 2025-03-09: needed for GHC == 9.6
   - ghc-exactprint == 1.8.*             # 2024-05-20: needed for GHC == 9.8
   - ghc-exactprint == 1.9.*             # 2024-08-27: needed for GHC == 9.10
   - ghc-lib == 9.2.*                    # 2022-02-17: preserve for GHC 8.10, 9.0
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 376f312d4d38..6da3ed118093 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -120543,6 +120543,32 @@ self: {
        hydraPlatforms = lib.platforms.none;
      }) {};
 
+  "ghc-exactprint_1_7_1_0" = callPackage
+    ({ mkDerivation, base, bytestring, Cabal-syntax, containers
+     , data-default, Diff, directory, fail, filemanip, filepath, free
+     , ghc, ghc-boot, ghc-paths, HUnit, mtl, ordered-containers
+     , silently, syb
+     }:
+     mkDerivation {
+       pname = "ghc-exactprint";
+       version = "1.7.1.0";
+       sha256 = "sha256-fu+n3Z5TWIsxL+XkOxtfSWxDlH1426jYhrRQUvFOqs0=";
+       isLibrary = true;
+       isExecutable = true;
+       libraryHaskellDepends = [
+         base bytestring containers data-default directory fail filepath
+         free ghc ghc-boot mtl ordered-containers syb
+       ];
+       testHaskellDepends = [
+         base bytestring Cabal-syntax containers data-default Diff directory
+         fail filemanip filepath ghc ghc-boot ghc-paths HUnit mtl
+         ordered-containers silently syb
+       ];
+       description = "ExactPrint for GHC";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "ghc-exactprint" = callPackage
     ({ mkDerivation, base, bytestring, Cabal-syntax, containers
      , data-default, Diff, directory, extra, filepath, free, ghc
