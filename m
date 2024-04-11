From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.01 -> 2024.04
Date: Thu, 11 Apr 2024 21:56:19 +0000
Message-ID: <302138.rc1561799480@nixpkgs.nixlore.dev>
In-Reply-To: <302138.rc1560349114@nixpkgs.nixlore.dev>
References: <302138@nixpkgs.nixlore.dev> <302138.rc1560349114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302138#discussion_r1561799480
X-GitHub-Login: flokli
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

It's already nicely packaged inside a case, and from outside I can only get you more blurry pictures.

In any case, let's not block the PR over this (and push it to another staging round). We can update the leaf turing expression in case we find an SPI flash somewhere on the board ;-)
