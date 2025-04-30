From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: init Pine64 Quartz64 B
Date: Wed, 30 Apr 2025 02:27:04 +0000
Message-ID: <394086.rc2067749711@nixpkgs.nixlore.dev>
In-Reply-To: <394086.rc2066138132@nixpkgs.nixlore.dev>
References: <394086@nixpkgs.nixlore.dev> <394086.rc2066138132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394086#discussion_r2067749711
X-GitHub-Login: felixsinger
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

Oops. Thanks for reporting it. Fixing it with #402958.
