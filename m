From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Wed, 06 Mar 2024 20:27:46 +0000
Message-ID: <292667.c1981725834@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1981725834
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since you are interested, I can add support for the Orange Pi 5 Plus, **given that you test normal functionality** (testing NVMe boot would be quite nice!). Please apply following patch to my tree (mind the dependency on #277997), build, test and let me know if it works out for you or not! Thank you :)
> 
> ```diff
> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> index 580277f327c9..3e37d7b228f0 100644
> --- a/pkgs/misc/uboot/default.nix
> +++ b/pkgs/misc/uboot/default.nix
> @@ -417,6 +417,14 @@ in {
>      filesToInstall = [ "u-boot.itb" "idbloader.img" "u-boot-rockchip.bin" ];
>    };
> 
> +  ubootOrangePi5Plus = buildUBoot {
> +    defconfig = "orangepi-5-plus-rk3588_defconfig";
> +    extraMeta.platforms = ["aarch64-linux"];
> +    BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
> +    ROCKCHIP_TPL = "${rkbin}/${rkbin.ROCKCHIP_TPL_RK3588}";
> +    filesToInstall = [ "u-boot.itb" "idbloader.img" "u-boot-rockchip.bin" ];
> +  };
> +
>    ubootPcduino3Nano = buildUBoot {
>      defconfig = "Linksprite_pcDuino3_Nano_defconfig";
>      extraMeta.platforms = ["armv7l-linux"];
> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> index 74ea8f383f8d..21e84b95edb3 100644
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -28554,6 +28554,7 @@ with pkgs;
>      ubootOlimexA64Teres1
>      ubootOrangePi3
>      ubootOrangePi5
> +    ubootOrangePi5Plus
>      ubootOrangePiPc
>      ubootOrangePiZeroPlus2H5
>      ubootOrangePiZero
> ```

I tried this and a dozen of other things, orange pi 5 plus is just stuck at the boot screen. No serial no hdmi. I suspect its the rk bins. But I get the feeling its a combination of rkbins and special u-boot flags.
