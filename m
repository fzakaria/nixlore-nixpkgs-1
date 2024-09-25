From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.*.open: fix for linux 6.11
Date: Wed, 25 Sep 2024 22:52:50 +0000
Message-ID: <344460.rc1776077227@nixpkgs.nixlore.dev>
In-Reply-To: <344460.rc1776038491@nixpkgs.nixlore.dev>
References: <344460@nixpkgs.nixlore.dev> <344460.rc1776038491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344460#discussion_r1776077227
X-GitHub-Login: fpletz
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

Oh, I see, that makes more sense. I'll fix that.
