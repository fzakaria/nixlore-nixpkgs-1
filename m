From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 21:20:34 +0000
Message-ID: <330917.rc1695978534@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1695847484@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1695847484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1695978534
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,155 @@
> [...]
> +      NO_HZ_IDLE = null;
> +      CONTEXT_TRACKING_FORCE = null;
> +      NO_HZ_FULL_NODEF = yes;
> +      NO_HZ_FULL = yes;
> +      NO_HZ = yes;
> +      NO_HZ_COMMON = yes;
> +      CONTEXT_TRACKING = yes;
> +

You're right, these are currently an Arch default: https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-/blob/main/config#L163-189

I thought these settings could be a CachyOS-specific tweak because it's common for these desktop performance oriented kernels to mess with RCU settings, for example both Zen and Xanmod set stuff similar to this and they aren't exactly Arch-specific. The commits in CachyOS/linux-cachyos which introduced these changes are from 2021-2022 and are poorly described, so it's hard to tell if the change came from Arch or was it a cachy customization back then.  

These RCU settings can affect latency performance, so they might be worth including.
