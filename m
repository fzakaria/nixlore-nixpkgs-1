From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Fri, 01 Mar 2024 22:18:05 +0000
Message-ID: <292667.rc1509631278@nixpkgs.nixlore.dev>
In-Reply-To: <292667.rc1509627167@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.rc1509627167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1509631278
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -407,6 +409,14 @@ in {
> [...]
>    };
>  
> +  ubootOrangePi5 = buildUBoot {
> +    defconfig = "orangepi-5-rk3588s_defconfig";
> +    extraMeta.platforms = ["aarch64-linux"];
> +    BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
> +    ROCKCHIP_TPL = "${rkbin}/bin/rk35/rk3588_ddr_lp4_2112MHz_lp5_2736MHz_v1.12.bin";
> +    filesToInstall = [ "u-boot.itb" "idbloader.img" "u-boot-rockchip.bin" ];

The SPI binary is only built for the Rock 5 Model B, not even EVB. At least for v2024.01.
