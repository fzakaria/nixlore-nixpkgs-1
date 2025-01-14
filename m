From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Tue, 14 Jan 2025 22:39:21 +0000
Message-ID: <373201.rc1915705407@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1912500096@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1912500096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1915705407
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -489,7 +489,7 @@ if [[ -z $_NIXOS_REBUILD_REEXEC && -n $canRun && -z $fast ]]; then
>          p=$(runCmd nix-build --no-out-link $buildFile -A "${attr:+$attr.}config.system.build.nixos-rebuild" "${extraBuildFlags[@]}")
>          SHOULD_REEXEC=1
>      elif [[ -z $flake ]]; then
> -        if p=$(runCmd nix-build --no-out-link --expr 'with import <nixpkgs/nixos> {}; config.system.build.nixos-rebuild' "${extraBuildFlags[@]}"); then
> +        if p=$(runCmd nix-build --no-out-link --expr 'with import "$nixpkgsPath/nixos" {}; config.system.build.nixos-rebuild' "${extraBuildFlags[@]}"); then

Resolved

I cannot mark this thread as resolved actually on Github, so I'm commenting that this thread, that I created, is for me resolved
