From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Wed, 09 Jul 2025 12:54:42 +0000
Message-ID: <413422.rc2194966493@nixpkgs.nixlore.dev>
In-Reply-To: <413422.rc2194925745@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.rc2194925745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2194966493
X-GitHub-Login: 6543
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

well thats a personal touch of mine I'd feel more comfortable knowing it is unique and sorted ... but you can remove it yes ... will do so for u
