From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Tue, 05 Mar 2024 12:41:51 +0000
Message-ID: <292667.rc1512765134@nixpkgs.nixlore.dev>
In-Reply-To: <292667.rc1512636962@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.rc1512636962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1512765134
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -151,6 +151,22 @@ in {
> [...]
>  
> +  armTrustedFirmwareRK3588 = buildArmTrustedFirmware rec {
> +    extraMakeFlags = [ "bl31" ];
> +    platform = "rk3588";
> +    extraMeta.platforms = ["aarch64-linux"];
> +    filesToInstall = [ "build/${platform}/release/bl31/bl31.elf"];
> +    platformCanUseHDCPBlob = true;
> +    # TODO: remove this condition once mainline ATF has support for the rk3588 platform

Arm trusted firmware uses Gerrit, that's their unit of code review, compared to PRs on GitHub.
