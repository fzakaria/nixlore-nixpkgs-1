From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Thu, 11 Apr 2024 10:38:15 +0000
Message-ID: <295155.rc1560804857@nixpkgs.nixlore.dev>
In-Reply-To: <295155.rc1558866319@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.rc1558866319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1560804857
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

I've tried creating a different derivation and adding it to `pkgs/top-level/all-packages.nix` as `hareHook` and it works with both native and cross-compilation; it, however, when set as an attribute of hare's `passthru` has the same issue with cross-compilation that the `hare.hook` solution had. Moreover, if we were to change to a different derivation, the current `setupHook` of hare would had to go to it and it would break hare's functionality on a `nix-shell`, since:

1. For `HAREPATH` to be set, the user would had to add `hareHook` to the nix-shell;
2. We would also need to find a way to disabling passing `-qRa<arch>` --- perhaps a pattern like `noDefaultFlags` ---, since, in a nix-shell, the user would prefer fine control of which options are passed to the binary.
