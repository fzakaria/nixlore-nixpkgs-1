From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/54] haskell.packages.ghc912.cabal-install: pass in Cabal 3.14.2.0
Date: Mon, 05 May 2025 12:40:45 +0000
Message-ID: <404362.patch.c5ba2b7e400c@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/c5ba2b7e400cb57736d463e34c77c2029f7f5526
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No version of GHC currently ships Cabal > 3.14.1.
---
 .../haskell-modules/configuration-common.nix           | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3e7a8643e395..e2731ebc1757 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -89,12 +89,10 @@ self: super:
     (
       let
         # !!! Use cself/csuper inside for the actual overrides
-        cabalInstallOverlay =
-          cself: csuper:
-          lib.optionalAttrs (lib.versionOlder self.ghc.version "9.12") {
-            Cabal = cself.Cabal_3_14_2_0;
-            Cabal-syntax = cself.Cabal-syntax_3_14_2_0;
-          };
+        cabalInstallOverlay = cself: csuper: {
+          Cabal = cself.Cabal_3_14_2_0;
+          Cabal-syntax = cself.Cabal-syntax_3_14_2_0;
+        };
       in
       {
         cabal-install =
