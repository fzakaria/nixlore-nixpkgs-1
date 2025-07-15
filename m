From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 19:59:05 +0000
Message-ID: <425068.rc2208536390@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205316498@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205316498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208536390
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt-rfc-style -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt -I nixpkgs=.

> > Just assume `nixfmt` is available on PATH. We do the same for `nix` in general.
> 
> I don't think an update script should assume any of its dependencies are already available on the PATH; `nix` itself is an exception, because logically it **must** be available to run the update script's shebang in the first place. It is also very unlikely that an update script would require a _specific_ version of nix.

While I do agree with that, the logic behind this argument is:

To be able to work on nixpkgs, you *must* have its `treefmt` available. If you don't have it available, you can't reasonably work on anything, without hitting CI errors all the time. Thus it's also a kind of requirement, similar to `nix` itself. Not as *hard* of a dependency, but nonetheless it is one.

Thus, one *could* say: Running any update scripts is only supported *from within the nixpkgs shell* - and thus `treefmt` would be available on PATH.

I mean... specifying `nixfmt` as a dependency in the shebang for those update scripts only works *by accident*. That is, because `nixfmt` *doesn't require any configuration in treefmt*. Consider an update script which writes `.yaml`. This would need to run `ymlfmt`, which is also part of `treefmt`. But there is specific configuration inside `ci/default.nix` for it. Thus, the only way this will ever work is to make `treefmt` available.

I guess, I just convinced myself that the only sensible way to do this is to *assume that the nixpkgs' provided `treefmt` is available on PATH* - and then encourage users to be inside nixpkgs' shell when they run these update scripts.
