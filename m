From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Sat, 05 Dec 2026 22:13:14 +0000
Message-ID: <416089.c7446471701@nixpkgs.nixlore.dev>
In-Reply-To: <416089@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#issuecomment-7446471701
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main tricky thing is dealing with [#416089 (comment)](https://github.com/NixOS/nixpkgs/pull/416089#discussion_r2421392088)
> 
> We either have to:
> 
>    * inject lld into dev shells and Haskell derivations (hacky, approach adopted in this PR)
> 
>    * switch to a stdenv with lld for Haskell packages
> 
>    * patch GHC so that it calls the C compiler such that the linker from the settings file is actually available to it even if it's not on the PATH (hacky, cause then you won't have lld on your path in dev shells)

My solution in https://github.com/NixOS/nixpkgs/pull/595942 is to use `linkFarm` to just expose `ld.lld` and put it on `gcc`'s PATH with `-B`. That still has the same issue as (3), namely that lld won't be on the dev shell PATH, but for https://github.com/NixOS/nixpkgs/pull/595942 this only affects 32-bit ARM devShells.

https://github.com/Skyb0rg007/nixpkgs/blob/83370da6c04ce1333d8bc557c3708b2b0267fc24/pkgs/development/compilers/ghc/common-hadrian.nix#L521-L534
