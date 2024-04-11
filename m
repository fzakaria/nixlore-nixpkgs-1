From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.01 -> 2024.04
Date: Thu, 11 Apr 2024 19:30:40 +0000
Message-ID: <302138.rc1561546431@nixpkgs.nixlore.dev>
In-Reply-To: <302138.rc1560349114@nixpkgs.nixlore.dev>
References: <302138@nixpkgs.nixlore.dev> <302138.rc1560349114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302138#discussion_r1561546431
X-GitHub-Login: samueldr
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

First of all, SPI != SPI Flash module. `&spi2` here is used to communicate with the PMIC.

Neither U-Boot nor Linux (from which U-Boot syncs regularly) declare an SPI Flash module.

Though, with that said, there are no "schematics" I can find, no list of hardware. Even the specs list is uh... incomplete.

The photos on the site are terribly crushed. @flokli: what's the chip at U18?

![rk1back](https://github.com/NixOS/nixpkgs/assets/132835/b28d4d5e-29f4-4b80-b8b2-a86c59959f8e)



Though, maybe we'll have more info soon, *someone* asked for more info about that topic.

 - https://lore.kernel.org/all/4lspwhoesvjvbaxlsx4fl6fbsnfte2qbpq2tmfupdpw5jh6vqp@oculnryb7ue6/
