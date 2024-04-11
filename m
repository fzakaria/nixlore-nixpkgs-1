From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.01 -> 2024.04
Date: Thu, 11 Apr 2024 02:12:40 +0000
Message-ID: <302138.rc1560349114@nixpkgs.nixlore.dev>
In-Reply-To: <302138.patch.35085ab73009@nixpkgs.nixlore.dev>
References: <302138@nixpkgs.nixlore.dev> <302138.patch.35085ab73009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302138#discussion_r1560349114
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -607,6 +607,14 @@ in {
> [...]
>    };
>  
> +  ubootTuringRK1RK3588 = buildUBoot {
> +    defconfig = "turing-rk1-rk3588_defconfig";
> +    extraMeta.platforms = [ "aarch64-linux" ];
> +    BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
> +    ROCKCHIP_TPL = rkbin.TPL_RK3588;
> +    filesToInstall = [ "u-boot.itb" "idbloader.img" "u-boot-rockchip.bin" ];

This shows that a SPI flash binary should also be compiled for the Turing Pi RK1. Please also add `"u-boot-rockchip-spi.bin"` ot the `filesToInstall` list. :)

https://github.com/u-boot/u-boot/blob/25049ad560826f7dc1c4740883b0016014a59789/configs/turing-rk1-rk3588_defconfig#L17
