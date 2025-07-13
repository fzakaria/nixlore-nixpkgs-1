From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Sun, 13 Jul 2025 18:30:46 +0000
Message-ID: <402198.rc2203487545@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2202508837@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2202508837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2203487545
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

Seems pretty obvious to me — it used to be passed twice, which doesn't make any sense.

Thinking about it some more, it might actually make sense to keep the second one rather than the first, so that it's possible to override the hardcoded flags?
