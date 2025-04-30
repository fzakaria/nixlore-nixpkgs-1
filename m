From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: init Pine64 Quartz64 B
Date: Wed, 30 Apr 2025 03:02:50 +0000
Message-ID: <394086.rc2067782717@nixpkgs.nixlore.dev>
In-Reply-To: <394086.rc2066138132@nixpkgs.nixlore.dev>
References: <394086@nixpkgs.nixlore.dev> <394086.rc2066138132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394086#discussion_r2067782717
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -606,6 +607,20 @@ in
>      filesToInstall = [ "u-boot.rom" ];
>    };
>  
> +  ubootQuartz64B = buildUBoot {
> +    defconfig = "quartz64-b-rk3566_defconfig";
> +    extraMeta.platforms = [ "aarch64-linux" ];
> +    BL31 = "${armTrustedFirmwareRK3568}/bl31.elf";
> +    ROCKCHIP_TPL = rkbin.TPL_RK3568;

They're the same.

```
~/.../bin/rk35 $ md5sum rk356*_ddr_{920,1056}MHz_v1.23.bin | sort -u
5db650a1c97fd572bdc96e5218fb9c02  rk3566_ddr_920MHz_v1.23.bin
5db650a1c97fd572bdc96e5218fb9c02  rk3568_ddr_920MHz_v1.23.bin
9aef462eee359e8cf7ac1367dfd0f8d8  rk3566_ddr_1056MHz_v1.23.bin
9aef462eee359e8cf7ac1367dfd0f8d8  rk3568_ddr_1056MHz_v1.23.bin
```

The RK3566 and RK3568 are largely the same, except for some peripherals.
