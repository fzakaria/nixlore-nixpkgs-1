From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mason: unbreak
Date: Mon, 13 Oct 2025 16:37:57 +0000
Message-ID: <425403.rc2426826050@nixpkgs.nixlore.dev>
In-Reply-To: <425403@nixpkgs.nixlore.dev>
References: <425403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425403#discussion_r2426826050
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable.bin git -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable.bin nixfmt git -I nixpkgs=.

No, this is omitted on purpose, please remove that again.

The expectation is, that you run this script *inside* `nix-shell`, where `treefmt` and `nixfmt` are available.
