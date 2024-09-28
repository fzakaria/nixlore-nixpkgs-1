From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ups: shutdown UPS at host shutdown
Date: Sat, 28 Sep 2024 15:54:45 +0000
Message-ID: <344940.rc1779662749@nixpkgs.nixlore.dev>
In-Reply-To: <344940.patch.ee7c981a157e@nixpkgs.nixlore.dev>
References: <344940@nixpkgs.nixlore.dev> <344940.patch.ee7c981a157e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344940#discussion_r1779662749
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -334,6 +335,7 @@ let
>          MINSUPPLIES = lib.mkDefault 1;
>          MONITOR = lib.flip lib.mapAttrsToList cfg.upsmon.monitor (name: monitor: with monitor; [ system powerValue user "\"@upsmon_password_${name}@\"" type ]);
>          NOTIFYCMD = lib.mkDefault "${pkgs.nut}/bin/upssched";
> +        POWERDOWNFLAG = "/run/killpower";

What do you think about putting this in `/run/nut/` along with the configs?
