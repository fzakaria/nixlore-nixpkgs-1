From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 10:59:53 +0000
Message-ID: <296867.rc1528323806@nixpkgs.nixlore.dev>
In-Reply-To: <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1528323806
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -832,7 +949,10 @@ let
>        # Enable initrd support.
>        BLK_DEV_INITRD    = yes;
>  
> -      PM_TRACE_RTC         = no; # Disable some expensive (?) features.
> +      # Allows debugging systems that get stuck during suspend/resume
> +      PM_TRACE             = yes;
> +      PM_TRACE_RTC         = yes;

https://github.com/torvalds/linux/blob/f6cef5f8c37f58a3bc95b3754c3ae98e086631ca/kernel/power/Kconfig#L295-L296
