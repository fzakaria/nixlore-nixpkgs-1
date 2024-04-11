From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Thu, 11 Apr 2024 09:55:50 +0000
Message-ID: <295155.rc1560759779@nixpkgs.nixlore.dev>
In-Reply-To: <295155.rc1558866319@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.rc1558866319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1560759779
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

Neither `--add-flags` nor `--append-flags` would work because the added `$NIX_HAREFLAGS` would be, respectively, before the subcommand --- *e. g.*, `hare $NIX_HAREFLAGS <cmd>` ---, causing a `unrecognized option: ` error, or after all arguments --- *e. g.*, `hare <cmd> $@ $NIX_HAREFLAGS` ---, which would make it be treated as an positional argument any time a path was passed and we cannot guarantee that every package invocation of the hare binary would be called without passing a path to it --- like so: `hare <cmd> <flags>`.

If there is a way to select at which index the appended flag would go, we would be able to use your `wrapProgram` solution.
