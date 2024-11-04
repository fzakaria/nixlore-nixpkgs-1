From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] NixOS `apply` script
Date: Mon, 04 Nov 2024 10:39:40 +0000
Message-ID: <344407.rc1827524797@nixpkgs.nixlore.dev>
In-Reply-To: <344407.patch.4e558812ac59@nixpkgs.nixlore.dev>
References: <344407@nixpkgs.nixlore.dev> <344407.patch.4e558812ac59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344407#discussion_r1827524797
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -841,12 +840,56 @@ else # [ -n "$rollback" ]
> [...]
> +    targetHostSudoCmd "${cmd[@]}"
> +elif [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" = dry-activate ]]; then
> +    # Legacy, without apply script, NixOS < 24.11
> +
> +    if [[ "$action" = switch || "$action" = boot ]]; then
> +        if [[ -z "$rollback" ]]; then
> +            : # We've already switched it so that hasApplyScript would check the right $pathToConfig
> +        else

maybe the two branches here should be swapped?
