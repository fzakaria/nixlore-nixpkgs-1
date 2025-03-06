From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Thu, 06 Mar 2025 03:41:14 +0000
Message-ID: <387173.rc1982641865@nixpkgs.nixlore.dev>
In-Reply-To: <387173.rc1982638800@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.rc1982638800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1982641865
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

GitLab Runner has an open feature request to remove this restriction on the Docker executor.

https://gitlab.com/gitlab-org/gitlab-runner/-/issues/26501

It doesn't look like they're going to fix it. Instead they favor the upcoming steps runner which executes commands directly instead of within a shell.

The current refactor still helps since it ensures the environment is complete before the steps runner executes a command.
