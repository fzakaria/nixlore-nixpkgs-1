From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Wed, 11 Jun 2025 11:52:02 +0000
Message-ID: <414837.rc2139939194@nixpkgs.nixlore.dev>
In-Reply-To: <414837.rc2134827902@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.rc2134827902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2139939194
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/bun-build-hook.sh b/pkgs/build-support/node/fetch-bun-deps/bun-build-hook.sh
> @@ -0,0 +1,30 @@
> [...]
> +        echo "bunConfigHook WARNING: a node interpreter was not added to the build, and is probably required to run 'bun $bunBuildScript'. A common symptom of this is getting 'command not found' errors for Nodejs related tools."
> +    fi
> +
> +    # shellcheck disable=SC2154
> +    # SC2154: bunBuildFlags is referenced but not assigned
> +    # This variable is provided by the Nix build environment, not assigned in this script
> +    if [[ -n "${bunBuildFlags-}" ]]; then
> +        bun run "$bunBuildScript" "${bunBuildFlags[@]}"

I believe it's preferable to use `bun run`, in case a package.json defines a script sharing a name with another subcommand (eg. `bun build` vs. `bun run build`)
