From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Sat, 12 Jul 2025 10:50:46 +0000
Message-ID: <402198.rc2202508837@nixpkgs.nixlore.dev>
In-Reply-To: <402198.patch.c2420281d2c0@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.patch.c2420281d2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2202508837
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -225,8 +228,7 @@ let
>            # Get a basic config file for later refinement with $generateConfig.
>            make $makeFlags \
>                -C . O="$buildRoot" $kernelBaseConfig \
> -              ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
> -              $makeFlags

This fix probably makes sense to be in its own commit? It's a bug fix regardless of the other changes.
