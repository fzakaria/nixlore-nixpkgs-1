From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Fri, 05 Jul 2024 14:06:43 +0000
Message-ID: <323493.rc1666853259@nixpkgs.nixlore.dev>
In-Reply-To: <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1666853259
X-GitHub-Login: SuperSandro2000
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

If we set this already, why are we doing the buildPhases above by hand? I am confused
