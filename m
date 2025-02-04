From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.compiler.ghc*Binary: use common NCG/useLLVM logic
Date: Tue, 04 Feb 2025 15:52:03 +0000
Message-ID: <379365.patch.d0d7d525be06@nixpkgs.nixlore.dev>
In-Reply-To: <379365@nixpkgs.nixlore.dev>
References: <379365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379365/commits/d0d7d525be063af2a34f1897cb36fc6aed828a6e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See bc6ffb69f03c16a739711086daa23c01e80232fb for context.
---
 pkgs/development/compilers/ghc/8.10.7-binary.nix | 2 +-
 pkgs/development/compilers/ghc/9.2.4-binary.nix  | 7 +------
 pkgs/development/compilers/ghc/9.6.3-binary.nix  | 7 +------
 3 files changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
index c4a20e7af4bc..6137777f2747 100644
--- a/pkgs/development/compilers/ghc/8.10.7-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.7-binary.nix
@@ -204,7 +204,7 @@ let
     ghcBinDists.${distSetName}.${stdenv.hostPlatform.system}
       or (throw "cannot bootstrap GHC on this platform ('${stdenv.hostPlatform.system}' with libc '${distSetName}')");
 
-  useLLVM = !stdenv.targetPlatform.isx86;
+  useLLVM = !(import ./common-have-ncg.nix { inherit lib stdenv version; });
 
   libPath = lib.makeLibraryPath (
     # Add arch-specific libraries.
diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
index c5a704e8ad86..e5e21a91b611 100644
--- a/pkgs/development/compilers/ghc/9.2.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.2.4-binary.nix
@@ -193,12 +193,7 @@ let
       ) binDistUsed.archSpecificLibraries
     )).nixPackage;
 
-  # GHC has other native backends (like PowerPC), but here only the ones
-  # we ship bindists for matter.
-  useLLVM =
-    !(
-      stdenv.targetPlatform.isx86 || (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isDarwin)
-    );
+  useLLVM = !(import ./common-have-ncg.nix { inherit lib stdenv version; });
 
   libPath = lib.makeLibraryPath (
     # Add arch-specific libraries.
diff --git a/pkgs/development/compilers/ghc/9.6.3-binary.nix b/pkgs/development/compilers/ghc/9.6.3-binary.nix
index ef4828814854..e392fdd02f5b 100644
--- a/pkgs/development/compilers/ghc/9.6.3-binary.nix
+++ b/pkgs/development/compilers/ghc/9.6.3-binary.nix
@@ -192,12 +192,7 @@ let
       ) binDistUsed.archSpecificLibraries
     )).nixPackage;
 
-  # GHC has other native backends (like PowerPC), but here only the ones
-  # we ship bindists for matter.
-  useLLVM =
-    !(
-      stdenv.targetPlatform.isx86 || (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isDarwin)
-    );
+  useLLVM = !(import ./common-have-ncg.nix { inherit lib stdenv version; });
 
   libPath = lib.makeLibraryPath (
     # Add arch-specific libraries.
