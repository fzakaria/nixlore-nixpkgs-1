From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Sun, 17 Dec 2023 22:00:39 +0000
Message-ID: <274565.rc1429285182@nixpkgs.nixlore.dev>
In-Reply-To: <274565@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#discussion_r1429285182
X-GitHub-Login: uninsane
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

this seems suspicious to me: why should hare dependencies be drawn from more than just one offset?

looking at other setup-hooks which do dependency detection seems to confirm this (use `targetOffset`):
- pkgs/build-support/pkg-config-wrapper/setup-hook.sh
- pkgs/by-name/cm/cmake/setup-hook.sh
