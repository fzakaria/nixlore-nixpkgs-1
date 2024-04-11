From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.01 -> 2024.04
Date: Thu, 11 Apr 2024 07:25:28 +0000
Message-ID: <302138.rc1560547333@nixpkgs.nixlore.dev>
In-Reply-To: <302138.rc1560349114@nixpkgs.nixlore.dev>
References: <302138@nixpkgs.nixlore.dev> <302138.rc1560349114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302138#discussion_r1560547333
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

I don't think it has an SPI flash. None of the technical spec listing, the u-boot commit introducing it (153ac950a59960967c752177ceda9fec1c55fc98), or any of the kernel refers to it in any way.

It still being enabled in the defconfig might just be a copypaste from another defconfig. I asked on the ML, but don't think we should add this on suspicion in the meantime.
