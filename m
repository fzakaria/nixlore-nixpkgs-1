From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 21:06:50 +0000
Message-ID: <414837.rc2134827086@nixpkgs.nixlore.dev>
In-Reply-To: <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev> <414837.patch.a59d2ae679c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#discussion_r2134827086
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-bun-deps/bun-build-hook.sh b/pkgs/build-support/node/fetch-bun-deps/bun-build-hook.sh
> @@ -0,0 +1,30 @@
> [...]
> +    echo "Executing bunBuildHook"
> +
> +    if [ -z "${bunBuildScript-}" ]; then
> +        bunBuildScript="build"
> +    fi
> +
> +    if ! type node > /dev/null 2>&1; then
> +        echo "bunConfigHook WARNING: a node interpreter was not added to the build, and is probably required to run 'bun $bunBuildScript'. A common symptom of this is getting 'command not found' errors for Nodejs related tools."

Bun has a `--bun` flag which can be used to provide an alias to bun for node in these cases. Consider mentioning it in this error message
