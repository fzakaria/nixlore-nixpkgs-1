From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] NixOS `apply` script
Date: Mon, 04 Nov 2024 13:11:29 +0000
Message-ID: <344407.rc1827709283@nixpkgs.nixlore.dev>
In-Reply-To: <344407.rc1827524797@nixpkgs.nixlore.dev>
References: <344407@nixpkgs.nixlore.dev> <344407.rc1827524797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344407#discussion_r1827709283
X-GitHub-Login: roberth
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

I think you're right. I've done some testing yesterday, and I couldn't reproduce it with a VM using the new workflow, and indeed this mistake would only show any real effect on "legacy" configs without `apply`, because `apply switch` always sets the profile.
I then got bogged down in https://github.com/NixOS/nix/issues/11791. I might just have to skip that issue, even though it seems to add minutes to the test.
