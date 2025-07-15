From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 17:49:09 +0000
Message-ID: <425068.rc2208205701@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205316498@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205316498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208205701
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt-rfc-style -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt -I nixpkgs=.

Without a pinned shell, working with direnv on staging-esque branches would be near impossible, I think. This works really well, I can run treefmt anywhere (and the results always match CI).

Except when I go back to really old branches to rebase them, for example some from r-ryantm. Then it starts downloading a lot. But that's not a problem of the pin, this would be even worse with a non-pinned shell. The pin makes this happen much less often.

That's assuming the alternative to a pinned shell is "take current nixpkgs' HEAD". If the alternative is "take whatever NixOS is currently running on", then... Is this what you'd be after, @sternenseemann?
