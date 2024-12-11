From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Wed, 11 Dec 2024 16:59:48 +0000
Message-ID: <347275.rc1880568640@nixpkgs.nixlore.dev>
In-Reply-To: <347275.rc1791858539@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev> <347275.rc1791858539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#discussion_r1880568640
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

Note to self: Set key, like lib.applyModuleArgsIfFunction does.
