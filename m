From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 10:23:08 +0000
Message-ID: <330917.rc1701656358@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1701290942@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1701290942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701656358
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
> @@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl2Only;
>      platforms = platforms.linux;
>      maintainers = [ lib.maintainers.hlolli ];
> -    broken = kernel.kernelOlder "5.4";
> +    broken = kernel != null && (kernel.kernelOlder "5.4" || (kernel.isCachy && (lib.versionAtLeast kernel.version "6.10")));

Some of the kernel modules had this, I guess it isn't really necessary
