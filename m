From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 10:56:37 +0000
Message-ID: <318226.rc1689569887@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689525259@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689525259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689569887
X-GitHub-Login: paparodeo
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

> We could probably fix `extra-cmake-modules` to install into `/lib/cmake` if that’s the only issue with `/lib`. Did you encounter anything that needed bare `/share`?

in the early commit i have annotated that vulkan headers / vulkan-loader needed it. given that these are default search paths for cmake removing them would well, remove the default search paths

> There are some packages that put executables in /lib and /share as a hacky kind of /libexec; I’m a little worried that could cause issues? Still a big improvement over the status quo though obviously.

the change i had which patched cmake should deal with that, i think: https://github.com/NixOS/nixpkgs/pull/318226/commits/52fa78963bf3615fe5e677667a2a021ac628b1f9 it doesn't add any paths from CMAKE_PREFIX_PATH when a binary is requested.  I opted to not use that change as i was triggering the new nixpkgs behaviour with an env var but i thought that would confuse people if they were trying to do builds via nix-shell and invoking cmake by hand and not via runPhase.
