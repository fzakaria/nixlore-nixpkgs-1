From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 14:57:20 +0000
Message-ID: <350751.rc1815171260@nixpkgs.nixlore.dev>
In-Reply-To: <350751.rc1815085691@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.rc1815085691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815171260
X-GitHub-Login: emilazy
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

If you comment on that issue I’m sure people would be able to help out making the hook work with and without `__structuredAttrs`, but I don’t think that needs doing for 24.11; just something that will need doing at some point. (I kind of hope we can default `__structuredAttrs` and `strictDeps` on for 25.05, but it’d be a big push.)
