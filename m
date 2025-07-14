From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Mon, 14 Jul 2025 05:24:39 +0000
Message-ID: <402198.rc2203872814@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2202508837@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2202508837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2203872814
X-GitHub-Login: RossComputerGuy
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

I've restored the change in the un-simplify commit. I don't think making the change in the order of the flags is that much of a deal breaker here. Maybe we do that in a different PR, or do we care enough to do it now?
