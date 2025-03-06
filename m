From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Thu, 06 Mar 2025 03:35:54 +0000
Message-ID: <387173.rc1982638800@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1982638800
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

Hmm something went wrong when testing this with the GitLab Runner Docker executor.

The shell hook runs but the GitLab Runner Docker executor prints `shell not found` right afterwards.

An [old version of their Docker executor docs](https://gitlab.com/gitlab-org/gitlab-runner/-/blob/runner-pipeline-to-rules-3/docs/executors/docker.md) says this:

> The image you choose to run your build in via `image` directive must have a working shell in its operating system `PATH`. Supported shells are `sh` or `bash` for Linux, and PowerShell for Windows. <mark>GitLab Runner cannot execute a command using the underlying OS system calls (like `exec`)</mark>.

I don't see this in the current docs anymore, but it's probably causing this issue.

`eval` doesn't seem like a proper alternative here due to differences in signal handling, redirection, and string substitution behavior.
