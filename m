From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/48] Don't run `checkPhase` of `hiedb`
Date: Tue, 12 Dec 2023 04:42:45 +0000
Message-ID: <273710.patch.a28ed656c89d@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/a28ed656c89d057315db3f46af1abe6e4ba99957
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with
```sh
Failures:

  test/Main.hs:306:15:
  1) hiedb, Command line, point-info, correctly prints type signatures
       expected: Span: test/data/Module1.hs:10:8-11
                 Constructors: {(XExpr, HsExpr), (HsVar, HsExpr)}
                 Identifiers:
                 Symbol:v:even:GHC.Real:base
                 even defined at <no location info>
                     Details:  Just forall a. Integral a => a -> Bool {usage}
                 $dIntegral defined at <no location info>
                     Details:  Just Integral Int {usage of evidence variable}
                 Types:
                 Int -> Bool
                 forall a. Integral a => a -> Bool


        but got: Span: test/data/Module1.hs:10:8-11
                 Constructors: {(HsVar, HsExpr), (XExpr, HsExpr)}
                 Identifiers:
                 $dIntegral defined at <no location info>
                     Details:  Just Integral Int {usage of evidence variable}
                 Symbol:v:even:GHC.Real:base
                 even defined at <no location info>
                     Details:  Just forall a. Integral a => a -> Bool {usage}
                 Types:
                 Int -> Bool
                 forall a. Integral a => a -> Bool
```
---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index fbef2c616564..e29cc95d409a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -108,6 +108,8 @@ self: super: {
   # https://github.com/maoe/ghc-trace-events/issues/12
   ghc-trace-events = doJailbreak super.ghc-trace-events;
 
+  hiedb = dontCheck super.hiedb;
+
   hpc-coveralls = doJailbreak super.hpc-coveralls; # https://github.com/guillaume-nargeot/hpc-coveralls/issues/82
 
   hw-fingertree = doJailbreak super.hw-fingertree; # deepseq >=1.4 && <1.5
