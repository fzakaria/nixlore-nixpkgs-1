From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: add script to sweep for unused overrides
Date: Mon, 24 Feb 2025 17:37:54 +0000
Message-ID: <384591.rc1968114274@nixpkgs.nixlore.dev>
In-Reply-To: <384591.rc1966864156@nixpkgs.nixlore.dev>
References: <384591@nixpkgs.nixlore.dev> <384591.rc1966864156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384591#discussion_r1968114274
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/sweep-overrides.sh b/maintainers/scripts/haskell/sweep-overrides.sh
> @@ -0,0 +1,70 @@
> [...]
> +
> +dir=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
> +
> +expression="with (import $dir/sweep-overrides.nix {$nix_args}); modified lenses.$property"
> +
> +#TODO: filter out packages to avoid unbuildable ones making their way into the closure
> +export NIXPKGS_ALLOW_BROKEN=1
> +export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

`(builtins.tryEval drv.outPath).success`.
