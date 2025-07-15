From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 20:46:54 +0000
Message-ID: <425068.rc2208636045@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205316498@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205316498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208636045
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt-rfc-style -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt -I nixpkgs=.

I can see some value in making `ci/default.nix`'s attributes available to the top-level pkgs set (e.g. as `_ci`). Being able to do `-p _ci.treefmt` or `_ci.nixfmt` may simplify things and avoid needing to assume the user has entered a nixpkgs dev shell.

I can also see making the nixpkgs shell a requirement for running (some) update scripts a reasonable solution.

Although, I don't think we should start assuming that all contributors routinely use treefmt and the shell. Many likely aren't aware of it or just prefer to do things manually. This is why we enforce formatting in CI :grin:

Personally, I'd like any update scripts that assume dependencies are available to add an appropriate error message when they aren't. E.g. explicitly telling users to run `nix-shell` from the root of nixpkgs before running the update script.

---

Slight tangent on using `treefmt` in scripts

I can see why a script may have preferred to use nixfmt directly; it doesn't need to know where the project root is, it doesn't do any caching in XDG_CACHE_HOME, it doesn't depend on unrelated formatters for other file formats, etc. Given we're unlikely to specify any configuration for nixfmt, I see _that_ as a non-argument in this case, although I have made the same argument in other cases.

That said, changing the rhetoric from "use nixfmt" to "use treefmt" does make sense more generally.

For scripts, it does mean that it'd be harder to do work in temp files, as treefmt only likes to run within the _actual_ project. It is still possible though, e.g. by using a temp working dir with `touch $projectRootFile` and running treefmt with `--no-cache`.
