From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.haskell-language-server: fix deps
Date: Wed, 02 Apr 2025 00:51:43 +0000
Message-ID: <395339.rc2023855028@nixpkgs.nixlore.dev>
In-Reply-To: <395339.patch.dc15ca767adb@nixpkgs.nixlore.dev>
References: <395339@nixpkgs.nixlore.dev> <395339.patch.dc15ca767adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395339#discussion_r2023855028
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1408,9 +1400,7 @@ self: super: {
>  
>    # The test suite depends on an impure cabal-install installation in
>    # $HOME, which we don't have in our build sandbox.
> -  cabal-install-parsers = dontCheck (super.cabal-install-parsers.override {
> -    Cabal-syntax = self.Cabal-syntax_3_10_3_0;

```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package cabal-install-parsers (cabal-install-parsers-0.6.1.1-8meeExLzuGzHHJO4ikZ4vI) requires Cabal-syntax-3.10.3.0-2U8Boie8mLdKbntrpHL5Qs
      package cabal-add (cabal-add-0.1) requires Cabal-syntax-3.10.3.0-2U8Boie8mLdKbntrpHL5Qs
      package cabal-add (cabal-add-0.1) requires Cabal-syntax-3.10.3.0-2U8Boie8mLdKbntrpHL5Qs
      package Cabal (Cabal-3.10.3.0-inplace) requires Cabal-syntax-3.10.3.0-inplace
(...)
*** abort because of serious configure-time warning from Cabal
```
