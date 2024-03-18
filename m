From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 17:47:10 +0000
Message-ID: <296867.rc1529003568@nixpkgs.nixlore.dev>
In-Reply-To: <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1529003568
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -62,10 +62,26 @@ let
> [...]
> +
> +      # Export known printks in debugfs
> +      PRINTK_INDEX              = whenAtLeast "5.15" yes;
>      };
>  
>      power-management = {
> -      CPU_FREQ_DEFAULT_GOV_PERFORMANCE = yes;
> +      CPU_FREQ_DEFAULT_GOV_SCHEDUTIL   = yes;

This seems upstream default now anyway, so probably a good change.
