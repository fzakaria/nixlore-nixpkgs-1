From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Mon, 09 Jun 2025 19:50:25 +0000
Message-ID: <385960.rc2136389342@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2094198547@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2094198547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2136389342
X-GitHub-Login: ConnorBaker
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

One example is creating scripts which run outside `stdenv` -- for example, the `magma.passthru.testers.all` script introduced here: https://github.com/NixOS/nixpkgs/pull/414612.

Is there an easy way to ensure `setup.sh` and all the goodies it has are sourced in such scripts, without polluting the shell with a bunch of other variables?
