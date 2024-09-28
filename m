From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ups: shutdown UPS at host shutdown
Date: Sat, 28 Sep 2024 17:40:58 +0000
Message-ID: <344940.rc1779723065@nixpkgs.nixlore.dev>
In-Reply-To: <344940.rc1779666649@nixpkgs.nixlore.dev>
References: <344940@nixpkgs.nixlore.dev> <344940.rc1779666649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344940#discussion_r1779723065
X-GitHub-Login: bjornfor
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

Maybe. Or if we want to make this configurable (and discoverable), maybe it's better to have an explicit option? power.ups.allowUpsKillPower? Or tell users to set `systemd.services.ups-killpower.enable = false`?

Is it overdesigning though? Why would someone not want to kill the UPS power? It's needed to ensure the systems come back up, so...

But I guess allowing null is an easy way to handle it -- it's not very obvious, but at least it's doable.

Data point: the apcupsd module does not have option to disable killpower. Nobody complained in 10+ years.
