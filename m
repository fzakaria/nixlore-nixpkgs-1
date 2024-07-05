From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Fri, 05 Jul 2024 07:00:09 +0000
Message-ID: <323493.rc1666409284@nixpkgs.nixlore.dev>
In-Reply-To: <323493.rc1665302934@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.rc1665302934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1666409284
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
> @@ -24,7 +24,12 @@ pnpmConfigHook() {
> [...]
>  
> -    pnpm install --offline --frozen-lockfile --ignore-script
> +    if [[ -n "$pnpmWorkspace" ]]; then
> +        extraPnpmInstallFlags="--filter=$pnpmWorkspace"
> +    fi
> +    runHook prePnpmInstall
> +
> +    pnpm install --offline --frozen-lockfile --ignore-script "$extraPnpmInstallFlags"

Nice, this also requires to document this variable and to allow others to use it. I revised the first commit to include this change, and I tested and documented this interface.
