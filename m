From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-lenses: build with required version of Cabal
Date: Tue, 20 May 2025 15:14:58 +0000
Message-ID: <406549.rc2098245016@nixpkgs.nixlore.dev>
In-Reply-To: <406549.rc2089617435@nixpkgs.nixlore.dev>
References: <406549@nixpkgs.nixlore.dev> <406549.rc2089617435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406549#discussion_r2098245016
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -650,7 +650,6 @@ broken-packages:
>    - cabal-install-ghc72 # failure in job https://hydra.nixos.org/build/233246160 at 2023-09-02
>    - cabal-install-ghc74 # failure in job https://hydra.nixos.org/build/233226625 at 2023-09-02
>    - cabalish # failure in job https://hydra.nixos.org/build/233193578 at 2023-09-02
> -  - cabal-lenses # failure in job https://hydra.nixos.org/build/233247565 at 2023-09-02

I'm not in a hurry for this, because I can use an overlay for the time being. I'd just like to make sure that the changes to `cabal-lenses` make it into nixpkgs eventually. I assumed that the `broken` flag in `hackagePackages.nix` would change the next time a hackage import was done, provided the change was previously made to `broken.yaml`. However, by targeting `master` instead of `haskell-upates`, perhaps there's a danger it will be overwritten, or at least cause merge conflicts.
