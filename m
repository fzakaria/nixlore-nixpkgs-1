From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 14:23:59 +0000
Message-ID: <350751.rc1815093643@nixpkgs.nixlore.dev>
In-Reply-To: <350751.rc1815085691@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.rc1815085691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815093643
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

just ran shellcheck over this and it doesn't warn for anything. I'm pretty sure I could get away without setting IFS, but it's an additional layer of protection against anything weird happening in the script. IFS does include space by default though, so theoretically it doesn't have to be set, I set it anyways for safety since we don't want to break up args by newlines.
