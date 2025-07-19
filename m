From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Sat, 19 Jul 2025 17:13:00 +0000
Message-ID: <385960.rc2217378228@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2094198547@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2094198547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2217378228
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

There is a use-case for `sortArray` in `stdenv` now: `getAllOutputNames` returns a different order of outputs depending on whether `__structuredAttrs` is turned on or not. This causes things like https://github.com/NixOS/nixpkgs/issues/425323#issuecomment-3078240957. If we were to sort these outputs by name, they would match between both cases.
