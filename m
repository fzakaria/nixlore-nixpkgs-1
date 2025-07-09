From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Wed, 09 Jul 2025 12:40:11 +0000
Message-ID: <413422.rc2194925745@nixpkgs.nixlore.dev>
In-Reply-To: <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2194925745
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1245,9 +1255,49 @@ in
> [...]
> +                      cfg.enabledApps
> +                      ++ lib.optionals (cfg.extraAppsEnable && cfg.extraApps != { }) (attrNames cfg.extraApps)
> +                    )
> +                  )
> +                }"
> +
> +                # Sort and make SHOULD_BE_ENABLED apps unique
> +                SHOULD_BE_ENABLED=$(echo $SHOULD_BE_ENABLED | tr ' ' '\n' | sort -u | tr '\n' ' ' | sed 's/ $//')

What's the reason for sorting them? They should already be in a stable order (and a stable order should not really be necessary for anything)
