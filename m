From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 10:19:22 +0000
Message-ID: <318226.rc1689525259@nixpkgs.nixlore.dev>
In-Reply-To: <318226.patch.8c9c8ade2f88@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.patch.8c9c8ade2f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689525259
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

There are some packages that put executables in `/lib` and `/share` as a hacky kind of `/libexec`; I’m a little worried that could cause issues? Still a big improvement over the status quo though obviously.
