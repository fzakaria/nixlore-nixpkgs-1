From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 17:54:47 +0000
Message-ID: <425068.rc2208225558@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205316498@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205316498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208225558
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt-rfc-style -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt -I nixpkgs=.

A different approach to this entirely:

Just assume `nixfmt` is available on PATH. We do the same for `nix` in general.

Those using direnv will have the CI pinned version. Those who are in a nix-shell directly, will do the same. Those who installed `nixfmt` on their system, will have that version and no additional downloads.

There is one problem with that: This only works for `nixfmt`, but not all the other formatters available through `treefmt`. Aka the `treefmt` inside nixpkgs' development shell not only provides other formatters as well, but also *configuration for all of them*. Thus, to get consistent results without CI failures, one basically *has* to use treefmt from nix-shell.
