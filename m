From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Wed, 10 Apr 2024 19:53:22 +0000
Message-ID: <295155.rc1559986036@nixpkgs.nixlore.dev>
In-Reply-To: <295155.rc1558866319@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.rc1558866319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1559986036
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/setup-hook.sh b/pkgs/by-name/ha/hare/setup-hook.sh
> @@ -1,9 +1,26 @@
> [...]
> +    HAREFLAGS="${HAREFLAGS-} ${hareDefaultFlags[*]}"
> +    export HAREFLAGS
> +    echoCmd 'HAREFLAGS' "$HAREFLAGS"
> +    makeFlagsArray+=(
> +        HARECACHE="$HARECACHE"
> +        HAREFLAGS="$HAREFLAGS"
> +    )
> +    echoCmd 'makeFlagsArray' "${makeFlagsArray[@]}"

I've tried a few approaches regarding wrapping the hare binary to no avail:

1. Creating a `hare() {}` bash function: It works on packages the call directly from the shell environment --- *e. g.*, [haredo](https://github.com/NixOS/nixpkgs/blob/85d3f97277c0a0b5b542951e8990b4bd2bbe2a26/pkgs/by-name/ha/haredoc/package.nix#L30) and [haredoc](https://github.com/NixOS/nixpkgs/blob/85d3f97277c0a0b5b542951e8990b4bd2bbe2a26/pkgs/by-name/ha/haredoc/package.nix#L30) ---, but not for packages that call it from a build tool --- *e. g.*, [bonsai](https://github.com/NixOS/nixpkgs/blob/85d3f97277c0a0b5b542951e8990b4bd2bbe2a26/pkgs/by-name/bo/bonsai/package.nix) with `make` ---, so it's a no go.
2. Creating `writeShellApplication` with the hare binary wrapped in it and adding it to `PATH` through the setup-hook the same way `HAREPATH` is set: Although the script ends up in `PATH`, it ends up after hare's derivation path, thus the latter has precedence over the former, which ends up not being used.

Any ideas on this, @uninsane? Perhaps we could try again a `hare.hook` attribute passed through `passthru`, since it would allow us to not have the unwrapped hare binary `PATH`, but we would still need to solve the cross-compilation brought upon the first iteration.
