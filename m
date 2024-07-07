From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Sun, 07 Jul 2024 07:42:13 +0000
Message-ID: <323493.rc1667629868@nixpkgs.nixlore.dev>
In-Reply-To: <323493.rc1666853259@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.rc1666853259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1667629868
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
> @@ -24,7 +24,12 @@ pnpmConfigHook() {
>  
>      echo "Installing dependencies"
>  
> -    pnpm install --offline --frozen-lockfile --ignore-script
> +    if [[ -n "$pnpmWorkspace" ]]; then
> +        extraPnpmInstallFlags="--filter=$pnpmWorkspace"
> +    fi

> If we set this already, why are we doing the buildPhases above by hand? I am confused

You are confused because (surprisingly) we don't have a `pnpm.buildHook`. If the project you try to package doesn't have a specific workspace you are interested in, using `npmHooks.npmBuildHook` probably will do the job. With a specific workspace you pretty much have to use `pnpm --filter=.. build`. Perhaps we should add `pnpm.buildHook`.
