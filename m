From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable CONFIG_SND_HDA_CODEC_CS8409
Date: Sun, 30 Jun 2024 10:39:13 +0000
Message-ID: <322968.rc1660146305@nixpkgs.nixlore.dev>
In-Reply-To: <322968.rc1660089610@nixpkgs.nixlore.dev>
References: <322968@nixpkgs.nixlore.dev> <322968.rc1660089610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322968#discussion_r1660146305
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -511,6 +511,7 @@ let
>        # Support configuring jack functions via fw mechanism at boot
>        SND_HDA_PATCH_LOADER = yes;
>        SND_HDA_CODEC_CA0132_DSP = whenOlder "5.7" yes; # Enable DSP firmware loading on Creative Soundblaster Z/Zx/ZxR/Recon
> +      SND_HDA_CODEC_CS8409 = module; # Cirrus Logic HDA Bridge CS8409

So these are all new regressions:

Result of `nixpkgs-review pr 322968` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxPackages_4_19_hardened.kernel
- linuxPackages_4_19_hardened.kernel.dev
- linuxPackages_5_10_hardened.kernel
- linuxPackages_5_10_hardened.kernel.dev
- linuxPackages_5_4_hardened.kernel
- linuxPackages_5_4_hardened.kernel.dev

  26 packages built:

- linuxPackages-libre.kernel
- linuxPackages-libre.kernel.dev
- linuxPackages.kernel
- linuxPackages.kernel.dev
- linuxPackages_5_15_hardened.kernel
- linuxPackages_5_15_hardened.kernel.dev
- linuxPackages_6_1_hardened.kernel
- linuxPackages_6_1_hardened.kernel.dev
- linuxPackages_hardened.kernel (linuxPackages_6_6_hardened.kernel)
- linuxPackages_hardened.kernel.dev (linuxPackages_6_6_hardened.kernel.dev)
- linuxPackages_6_8_hardened.kernel
- linuxPackages_6_8_hardened.kernel.dev
- linuxPackages_6_9_hardened.kernel
- linuxPackages_6_9_hardened.kernel.dev
- linuxPackages_latest-libre.kernel
- linuxPackages_latest-libre.kernel.dev
- linuxPackages_latest.kernel
- linuxPackages_latest.kernel.dev
- linuxPackages_lqx.kernel
- linuxPackages_lqx.kernel.dev
- linuxPackages_xanmod.kernel
- linuxPackages_xanmod.kernel.dev
- linuxPackages_xanmod_latest.kernel (linuxPackages_xanmod_stable.kernel)
- linuxPackages_xanmod_latest.kernel.dev (linuxPackages_xanmod_stable.kernel.dev)
- linuxPackages_zen.kernel
- linuxPackages_zen.kernel.dev
