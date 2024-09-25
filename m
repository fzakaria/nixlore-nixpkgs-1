From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.*.open: fix for linux 6.11
Date: Wed, 25 Sep 2024 21:57:59 +0000
Message-ID: <344460.rc1776038491@nixpkgs.nixlore.dev>
In-Reply-To: <344460.patch.841f166ff96f@nixpkgs.nixlore.dev>
References: <344460@nixpkgs.nixlore.dev> <344460.patch.841f166ff96f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344460#discussion_r1776038491
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
> @@ -18,6 +19,13 @@ stdenv.mkDerivation ({
>      inherit hash;
>    };
>  
> +  patches =
> +    # Fixes framebuffer with linux 6.11
> +    lib.optional (lib.versionOlder "550.40.71" nvidia_x11.version) (fetchpatch {

This kind of patch will be really hard to maintain in the future, because we'll need to stop applying it once nvidia lands their own fix. For example I expect this will blow up when #344524 lands.
That is why we tend to apply patches to specific releases in `default.nix` and not in the generic builders.

I also wonder how difficult it would be to apply a patch to both the proprietary and open drivers, since patches only tend to touch their linux compat layer which is shared by both drivers.
