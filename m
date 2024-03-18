From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 13:48:41 +0000
Message-ID: <296867.rc1528594144@nixpkgs.nixlore.dev>
In-Reply-To: <296867.rc1528323806@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.rc1528323806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1528594144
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

> Yes, that's a feature. The idea is that debugging information is stored in the RTC, and can be recovered if the machine is locked up. Systemd will revert the RTC to the correct value if the suspend/resume succeeds.

That doesn't look like something that should be enabled by default, as it breaks https://github.com/NixOS/nixpkgs/pull/279459.

CONFIG_RTC_HCTOSYS
If you say yes here, the system time (wall clock) will be set using the value read from a specified RTC device. This is useful to avoid unnecessary fsck runs at boot time, and to network better.
