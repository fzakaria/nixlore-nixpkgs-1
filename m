From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Thu, 11 Apr 2024 23:13:53 +0000
Message-ID: <295155.rc1561844771@nixpkgs.nixlore.dev>
In-Reply-To: <295155.rc1558866319@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.rc1558866319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1561844771
X-GitHub-Login: uninsane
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

as for the `noDefaultFlags` stuff, i notice several build hooks support attributes like `mesonBuildType = "plain"|"debug"|"release"|...` (e.g. `cmakeBuildType` for cmake, `cargoBuildType` for rust, `dubBuildType` for Dlang),  so `hareBuildType = "plain"|"release"` may be an idiomatic way to control whether we pass the `-R` flag or not.

hopefully i'll have some time to dig into the wrapper stuff this weekend.
