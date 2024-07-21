From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.python-telegram-bot: specify optional dependencies
Date: Sun, 21 Jul 2024 12:40:51 +0000
Message-ID: <328875.rc1685730859@nixpkgs.nixlore.dev>
In-Reply-To: <328875.patch.df05cd356ad7@nixpkgs.nixlore.dev>
References: <328875@nixpkgs.nixlore.dev> <328875.patch.df05cd356ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328875#discussion_r1685730859
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
> @@ -134,12 +134,7 @@ in lib.listToAttrs (map (component: lib.nameValuePair component (
> [...]
>      meta = old.meta // {
> -      broken = lib.elem component [
> -        # pinned version incompatible with urllib3>=2.0
> -        "telegram_bot"
> -        # depends on telegram_bot
> -        "telegram"
> -      ];
> +      broken = lib.elem component [ ];

@mweinelt Should I remove this line completely?
