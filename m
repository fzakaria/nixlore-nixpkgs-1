From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] haskell.packages.ghc98.Chart-diagrams: Remove obsolete jailbreaks
Date: Sat, 23 Dec 2023 11:11:10 +0000
Message-ID: <276275.patch.929d6d03e9ad@nixpkgs.nixlore.dev>
In-Reply-To: <276275@nixpkgs.nixlore.dev>
References: <276275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276275/commits/929d6d03e9ad34490e8e59d3c5ed943e7c9e74cf
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some dependencies of Chart-diagrams have been updated and no longer
require Cabal jailbreaks.

Of the remaining jailbreaks, I have added links to GitHub issues/PRs,
where they exist.
---
 .../haskell-modules/configuration-ghc-9.8.x.nix       | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index ae606a0526f9..e28c3a7d1e26 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -88,11 +88,8 @@ self: super: {
   terminfo_0_4_1_6 = doJailbreak super.terminfo_0_4_1_6;
 
   inherit (pkgs.lib.mapAttrs (_: doJailbreak ) super)
-    active  # base <4.19
-    blaze-svg  # base <4.19
-    bmp  # bytestring <0.12
-    commutative-semigroups  # base < 4.19
-    diagrams-lib  # base <4.19, text <2.1
+    blaze-svg  # base <4.19  https://github.com/diagrams/blaze-svg/pull/2
+    diagrams-lib  # base <4.19, text <2.1  https://github.com/diagrams/diagrams-lib/pull/364
     diagrams-postscript  # base <4.19, bytestring <0.12
     diagrams-svg  # base <4.19, text <2.1
     free  # Because we bumped the version of th-abstraction above.^
@@ -101,9 +98,7 @@ self: super: {
     hw-prim  # doctest < 0.22, ghc-prim < 0.11, hedgehog < 1.4
     newtype-generics  # base < 4.19
     primitive-unlifted  # bytestring < 0.12
-    semigroupoids  # base <4.18
-    stack  # yaml >=0.10.4.0 && <0.11  https://github.com/commercialhaskell/stack/issues/4485
-    statestack  # base <4.19
+    statestack  # base <4.19  https://github.com/diagrams/statestack/pull/11
     svg-builder   # base <4.19, bytestring <0.12, text <2.1
   ;
 
