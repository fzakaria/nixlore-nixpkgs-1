From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: init Pine64 Quartz64 B
Date: Tue, 29 Apr 2025 11:41:34 +0000
Message-ID: <394086.rc2066138132@nixpkgs.nixlore.dev>
In-Reply-To: <394086.patch.7f390bd94cab@nixpkgs.nixlore.dev>
References: <394086@nixpkgs.nixlore.dev> <394086.patch.7f390bd94cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394086#discussion_r2066138132
X-GitHub-Login: RadxaYuntian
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

So TPL_RK3566 is not used after all?
