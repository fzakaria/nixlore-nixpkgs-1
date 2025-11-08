From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Sat, 08 Nov 2025 17:44:43 +0000
Message-ID: <363209.rc2507039917@nixpkgs.nixlore.dev>
In-Reply-To: <363209.rc2498058175@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev> <363209.rc2498058175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#discussion_r2507039917
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -893,29 +893,46 @@ in
> [...]
> -            ls | sort | comm -3 -2 ${lingeringUsersFile} - | xargs -r ${pkgs.systemd}/bin/loginctl  enable-linger
> +
> +            if (( ''${#nonLingeringUserNames[*]} > 0 )); then
> +                ${pkgs.systemd}/bin/loginctl disable-linger "''${nonLingeringUserNames[@]}"
> +            fi
> +            if (( ''${#lingeringUserNames[*]} > 0 )); then
> +                ${pkgs.systemd}/bin/loginctl enable-linger "''${lingeringUserNames[@]}"
> +            fi

That commit is not in here, and your current changes would very much conflict if that is in some other PR. But yes, if you want to pick that commit into here, go ahead.
