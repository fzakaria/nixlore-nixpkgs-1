From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Sun, 17 Dec 2023 23:58:13 +0000
Message-ID: <274565.rc1429316982@nixpkgs.nixlore.dev>
In-Reply-To: <274565.rc1429285182@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev> <274565.rc1429285182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#discussion_r1429316982
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/setup-hook.sh b/pkgs/by-name/ha/hare/setup-hook.sh
> @@ -1,9 +1,10 @@
> [...]
>              addToSearchPath HAREPATH "$1/src/hare/$haredir"
>          fi
>      done
>  }
>  
> -addEnvHooks "$hostOffset" addHarepath
> +addEnvHooks "${hostOffset:?}" addHarepath
> +addEnvHooks "${targetOffset:?}" addHarepath

I've taken a look at your [bonsai PR](https://github.com/NixOS/nixpkgs/pull/233892/) and I think I can explain why you had to manually add the dependencies to `HAREPATH` and why I should revert this change.

`Hare` binaries, when written in pure `Hare` --- *i. e.*, no `hare build -l<c-lib>` --- are statically linked, so its third party libraries in `nixpkgs` should only be added to `nativeBuildInputs` --- build only dependencies --- and not to `buildInputs` --- runtime dependencies.

In the case of the aforementioned PR, moving `hare-json` and `hare-ev` from `buildInputs` to `nativeBuildInputs` will solve the problem.

`Hare` `Error: unknown mnemonic` errors are caused because it is using the `buildPlatform` architecture as its target platform. For cross-compilation, we must find a way to pass the `-a` flag to `Hare`.
