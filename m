From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ups: shutdown UPS at host shutdown
Date: Sat, 28 Sep 2024 17:21:01 +0000
Message-ID: <344940.rc1779720096@nixpkgs.nixlore.dev>
In-Reply-To: <344940.rc1779662749@nixpkgs.nixlore.dev>
References: <344940@nixpkgs.nixlore.dev> <344940.rc1779662749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344940#discussion_r1779720096
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -334,6 +335,7 @@ let
>          MINSUPPLIES = lib.mkDefault 1;
>          MONITOR = lib.flip lib.mapAttrsToList cfg.upsmon.monitor (name: monitor: with monitor; [ system powerValue user "\"@upsmon_password_${name}@\"" type ]);
>          NOTIFYCMD = lib.mkDefault "${pkgs.nut}/bin/upssched";
> +        POWERDOWNFLAG = "/run/killpower";

It might work now, because of how /run/nut gets created. But I think it should be a RuntimeDirectory=, which means it'll be unmounted by the time the killpower service runs. We need to store the flag somewhere that outlives all normal services.

Note that upstream suggests /etc/killpower. I opted for /run because I prefer ramfs when that is possible. (And upsmon supports both volatile and non-volatile filesystems -- it'll remove the POWERDOWNFLAG on startup if it exists.)
