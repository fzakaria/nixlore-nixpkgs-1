From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 11:26:30 +0000
Message-ID: <318226.rc1689604322@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689525259@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689525259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689604322
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -1,5 +1,14 @@
> [...]
> +
> +    addToSearchPath CMAKE_LIBRARY_PATH "$1/lib"
> +    addToSearchPath CMAKE_LIBRARY_PATH "$1"
> +
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/lib/cmake"
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/share/cmake"
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/lib"
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/share"

Thanks for elaborating. I think the patch behaviour seems like it’d get us closer to where we want to be overall. Maybe we could set the `NIXPKGS_CMAKE_DISABLE_BIN_PREFIX` variable in a hook instead of directly in the `cmake` invocation? Nix development shells have a bunch of impurities and weirdnesses anyway, so I think it’s okay if we just make the happy path work.
