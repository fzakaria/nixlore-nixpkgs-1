From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ups: shutdown UPS at host shutdown
Date: Sat, 28 Sep 2024 16:07:56 +0000
Message-ID: <344940.rc1779666649@nixpkgs.nixlore.dev>
In-Reply-To: <344940.patch.ee7c981a157e@nixpkgs.nixlore.dev>
References: <344940@nixpkgs.nixlore.dev> <344940.patch.ee7c981a157e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344940#discussion_r1779666649
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -575,6 +577,23 @@ in
>        ];
>      };
>  
> +    systemd.services.ups-killpower = {
> +      enable = cfg.upsd.enable;

Should we also check `cfg.upsmon.settings.POWERDOWNFLAG != null` here, so that users can easily disable this behavior?
