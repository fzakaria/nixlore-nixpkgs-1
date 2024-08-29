From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power.ups: remove `with lib;`
Date: Thu, 29 Aug 2024 22:08:42 +0000
Message-ID: <338056.rc1737271646@nixpkgs.nixlore.dev>
In-Reply-To: <338056.rc1735520453@nixpkgs.nixlore.dev>
References: <338056@nixpkgs.nixlore.dev> <338056.rc1735520453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338056#discussion_r1737271646
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -444,51 +441,51 @@ in
> [...]
>  
> -  config = mkIf cfg.enable {
> +  config = lib.mkIf cfg.enable {
>  
>      assertions = [
>        (let
> -        totalPowerValue = foldl' add 0 (map (monitor: monitor.powerValue) (attrValues cfg.upsmon.monitor));
> +        totalPowerValue = lib.foldl' lib.add 0 (map (monitor: monitor.powerValue) (lib.attrValues cfg.upsmon.monitor));

@philiptaron should we better use `add`/`builtins.add`/`lib.add`

https://github.com/NixOS/nixpkgs/blob/master/lib/trivial.nix#L354
