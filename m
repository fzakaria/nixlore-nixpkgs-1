From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Tue, 08 Oct 2024 13:15:56 +0000
Message-ID: <347275.rc1791858539@nixpkgs.nixlore.dev>
In-Reply-To: <347275.patch.453c8f73490c@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev> <347275.patch.453c8f73490c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#discussion_r1791858539
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -794,6 +803,41 @@ if [ -z "$rollback" ]; then
> [...]
>          fi
> +    elif [ "$action" = build-image ]; then
> +        if [[ -z $buildingAttribute ]]; then
> +            variants="$(
> +                runCmd nix-instantiate --eval --json --expr \
> +                "let
> +                    value = import \"$(realpath $buildFile)\";
> +                    set = if builtins.isFunction value then value {} else value;

Not proud of this and happy for hints on how to improve this. It's meant to support the case where e.g. `default.nix` returns a function where each parameter has a default value, i.e. the common `{pkgs ? import <nixpkgs> {}}:`. nix-build seems to handle it fine, but nix-instantiate does not.
