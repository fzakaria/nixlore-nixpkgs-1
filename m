From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Sat, 17 May 2025 19:55:51 +0000
Message-ID: <385960.rc2094198547@nixpkgs.nixlore.dev>
In-Reply-To: <385960.patch.38a823246126@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.patch.38a823246126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2094198547
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredArray/isDeclaredArray.bash b/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredArray/isDeclaredArray.bash
> @@ -0,0 +1,14 @@
> [...]
> +# - inputArrayRef: a reference to an array (not mutated)
> +#
> +# Returns 0 if the array is declared, 1 otherwise.
> +isDeclaredArray() {
> +  # NOTE: We must dereference the name ref to get the type of the underlying variable.
> +  # shellcheck disable=SC2034
> +  local -nr inputArrayRef="$1" && [[ ${!inputArrayRef@a} =~ a ]]
> +}

We do a bunch of checks for "is array" in `stdenv/generic/setup.sh`. Even though we use case statements there, I think abstracting away this into two calls to `isDeclaredArray` / `isDeclaredMap` makes the code much more readable.

If we wanted to use it there, we'd need to make this part of stdenv, though - not another setup hook. Thus.. I suggest to do just that, for those two functions.
