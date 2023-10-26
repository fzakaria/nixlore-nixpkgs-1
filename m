From: "lamarios" <lamarios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Thu, 26 Oct 2023 02:59:36 +0000
Message-ID: <261378.rc1372520705@nixpkgs.nixlore.dev>
In-Reply-To: <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1372520705
X-GitHub-Login: lamarios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,78 @@
> [...]
> +                  {command}`cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_available_preferences`
> +                  :::
> +                '';
> +              };
> +
> +              epp_state_for_BAT = mkOption {
> +                type = types.str;
> +                default = "power";

@h7x4, I had to make changes, i realized i inverted the defaults for battery and ac modes... This was balance_performance before
