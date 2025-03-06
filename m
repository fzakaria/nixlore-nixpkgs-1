From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Thu, 06 Mar 2025 04:31:15 +0000
Message-ID: <387173.rc1982672546@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1982672546
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1108,165 +1103,204 @@ rec {
> [...]
> +        set +e
> +        [ -n "$PS1" -a -z "$NIX_SHELL_PRESERVE_PROMPT" ] && PS1='\n\[\033[1;32m\][nix-shell:\w]\$\[\033[0m\] '
> +        if [ "$(type -t runHook)" = function ]; then runHook shellHook; fi
> +        unset NIX_ENFORCE_PURITY
> +        shopt -u nullglob
> +        shopt -s execfail
> +
> +        if [[ "$#" -gt 0 ]]; then exec "$@"; fi

Don't need the conditional. `exec` without parameters works fine.

https://www.gnu.org/software/bash/manual/html_node/Bourne-Shell-Builtins.html#index-exec
