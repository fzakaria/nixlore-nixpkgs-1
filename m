From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Wed, 10 Apr 2024 11:52:38 +0000
Message-ID: <295155.rc1559303682@nixpkgs.nixlore.dev>
In-Reply-To: <295155.rc1558866319@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.rc1558866319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1559303682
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

I like your idea of wrapping the hare executable: We avoid the need for integration with each new build tool, while achieving the same, that is, passing HAREFLAGS to the executable.

I also think that we can split what's being done in the setup-hook:

1. `HARECACHE` being only an environment variable still allows the hare binary to use, while also allowing build tools to have access to its value;
2. The *default* `HAREFLAGS` now are `-q`, for not polluting the build logs; `-R`, for building on release mode; and `-a<arch>`, for cross-compiling. I believe we should add a `hareDontUseReleaseMode` --- or something equivalent --- attribute, defaulting to `false`, to allow derivation to disable the `-R`, since, although rare, it may rely on the `debug` module.
