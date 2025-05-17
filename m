From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Sat, 17 May 2025 13:14:33 +0000
Message-ID: <402198.rc2094119885@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2094087732@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2094087732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2094119885
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -226,14 +229,14 @@ let
>            make $makeFlags \
>                -C . O="$buildRoot" $kernelBaseConfig \
>                ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
> -              $makeFlags
> +              ''${makeFlags[@]}

It shouldn't matter if `__structuredAttrs` is set for it to be an array afaik. It seems like every time I run into it, it's an array and `__structuredAttrs` isn't set.
