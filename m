From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 14:19:16 +0000
Message-ID: <350751.rc1815085691@nixpkgs.nixlore.dev>
In-Reply-To: <350751.patch.09cec0f560e3@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.patch.09cec0f560e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815085691
X-GitHub-Login: Scrumplex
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

I am a little unsure about this. Shellcheck would definitely warn here, but I assume wrapping this with quotes would break the loop. If only we had structured attrs by default :sweat_smile:
