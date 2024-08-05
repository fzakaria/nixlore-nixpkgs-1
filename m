From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Mon, 05 Aug 2024 14:59:25 +0000
Message-ID: <323493.rc1704254657@nixpkgs.nixlore.dev>
In-Reply-To: <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1704254657
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
> @@ -24,7 +24,12 @@ pnpmConfigHook() {
> [...]
>  
> -    pnpm install --offline --frozen-lockfile --ignore-script
> +    if [[ -n "$pnpmWorkspace" ]]; then
> +        pnpmInstallFlags+=("--filter=$pnpmWorkspace")
> +    fi
> +    runHook prePnpmInstall
> +
> +    pnpm install --offline --frozen-lockfile --ignore-script "${pnpmInstallFlags[@]}"

Same here (`--ignore-scripts`)
