From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc98: drop unevaluatable packages
Date: Mon, 01 Jan 2024 14:54:07 +0000
Message-ID: <278076.patch.f319d4797185@nixpkgs.nixlore.dev>
In-Reply-To: <278076@nixpkgs.nixlore.dev>
References: <278076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278076/commits/f319d4797185c80f94efbb12048a4f16aae5f922
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.packages.ghc98` has a few packages that fails to evaluate
by referring non-existent attributes. This turns evaluation attempts into
unrecoverable errors.

Before the change an attempt to instantiate all `ghc98` packages failed
as:

    $ nix-instantiate --strict --eval --expr 'with import ./. {}; lib.mapAttrs (n: v: builtins.tryEval (lib.isDerivation v)) haskell.packages.ghc98'
    error:
       error: function 'anonymous lambda' called without required argument 'system-cxx-std-lib'

    at pkgs/development/haskell-modules/hackage-packages.nix:272997:6:

        272996|   "simdutf" = callPackage
        272997|     ({ mkDerivation, base, hspec, hspec-discover, system-cxx-std-lib }:
             |      ^
        272998|      mkDerivation {

The change follows ghc96 defitnition of `system-cxx-std-lib = null;`.
---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index cab81349733e..d7a214de0ca0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -39,6 +39,7 @@ self: super: {
   process = null;
   rts = null;
   stm = null;
+  system-cxx-std-lib = null;
   template-haskell = null;
   # GHC only builds terminfo if it is a native compiler
   terminfo = if pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform then null else self.terminfo_0_4_1_6;
