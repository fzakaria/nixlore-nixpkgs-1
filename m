From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.01 -> 2024.04
Date: Thu, 11 Apr 2024 07:30:20 +0000
Message-ID: <302138.rc1560560820@nixpkgs.nixlore.dev>
In-Reply-To: <302138.rc1560349114@nixpkgs.nixlore.dev>
References: <302138@nixpkgs.nixlore.dev> <302138.rc1560349114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302138#discussion_r1560560820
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

I'm not a DT expert, maybe @samueldr can weigh in here but I do see a node for SPI on the RK1: https://github.com/u-boot/u-boot/blob/25049ad560826f7dc1c4740883b0016014a59789/arch/arm/dts/rk3588-turing-rk1.dtsi#L283

Almost similar to the Rkcok 5B's DT: https://github.com/u-boot/u-boot/blob/25049ad560826f7dc1c4740883b0016014a59789/arch/arm/dts/rk3588-rock-5b.dts#L409
