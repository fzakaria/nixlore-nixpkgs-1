From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 21:11:57 +0000
Message-ID: <414837.rc2134828229@nixpkgs.nixlore.dev>
In-Reply-To: <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134828229
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/bun-build-hook.sh b/pkgs/build-support/node/fetch-bun-deps/bun-build-hook.sh
> @@ -0,0 +1,30 @@
> [...]
> +
> +    # shellcheck disable=SC2154
> +    # SC2154: bunBuildFlags is referenced but not assigned
> +    # This variable is provided by the Nix build environment, not assigned in this script
> +    if [[ -n "${bunBuildFlags-}" ]]; then
> +        bun run "$bunBuildScript" "${bunBuildFlags[@]}"
> +    else
> +        bun run "$bunBuildScript"

```suggestion
        bun "$bunBuildScript"
```
