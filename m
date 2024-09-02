From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: add recommendedSysctlSettings
Date: Mon, 02 Sep 2024 08:45:48 +0000
Message-ID: <268121.rc1740549090@nixpkgs.nixlore.dev>
In-Reply-To: <268121.rc1739966718@nixpkgs.nixlore.dev>
References: <268121@nixpkgs.nixlore.dev> <268121.rc1739966718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268121#discussion_r1740549090
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -105,6 +114,22 @@ in
>        }
>      ];
>  
> +    # https://wiki.archlinux.org/title/Zram#Optimizing_swap_on_zram
> +    boot.kernel.sysctl = lib.mkIf cfg.recommendedSysctlSettings {
> +      # https://github.com/pop-os/default-settings/blob/041cd94158142d6a34d2e684c847ac239a5ba086/etc/sysctl.d/10-pop-default-settings.conf#L2-L3
> +      # These values are what PopOS always uses, Perhaps they could be moved to `nixos/modules/config/sysctl.nix`

I think those values were based on this benchmark?
https://www.reddit.com/r/Fedora/comments/mzun99/new_zram_tuning_benchmarks/
