From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 14:51:51 +0000
Message-ID: <350751.rc1815161528@nixpkgs.nixlore.dev>
In-Reply-To: <350751.rc1815085691@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.rc1815085691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815161528
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
> @@ -23,10 +23,13 @@ pnpmConfigHook() {
> [...]
>  
>      echo "Installing dependencies"
> -
> -    if [[ -n "$pnpmWorkspace" ]]; then
> -        pnpmInstallFlags+=("--filter=$pnpmWorkspace")
> +    if [[ -n "$pnpmWorkspaces" ]]; then
> +        local IFS=" "
> +        for ws in $pnpmWorkspaces; do

I'll be honest, most of the linked PRs are going right over my head since I don't understand exactly what would need to be changed for `__structuredAttrs` to work properly(or at all)
