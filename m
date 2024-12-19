From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxManualConfig: forbid config errors on aarch64
Date: Thu, 19 Dec 2024 09:59:21 +0000
Message-ID: <366004.rc1891532231@nixpkgs.nixlore.dev>
In-Reply-To: <366004.rc1891478504@nixpkgs.nixlore.dev>
References: <366004@nixpkgs.nixlore.dev> <366004.rc1891478504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366004#discussion_r1891532231
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -60,7 +60,8 @@ lib.makeOverridable ({ # The kernel source tarball.
>    # symbolic name and `patch' is the actual patch.  The patch may
>    # optionally be compressed with gzip or bzip2.
>    kernelPatches ? []
> -, ignoreConfigErrors ? stdenv.hostPlatform.linux-kernel.name != "pc"
> +, ignoreConfigErrors ?
> +  !lib.elem stdenv.hostPlatform.linux-kernel.name [ "aarch64-multiplatform" "pc" ]

I would like that in the end, but I want to be gradual about it — people using platforms other than the defaults are more likely to have weird configs that'll break, so I think we should start with this, make sure it doesn't break too much, and then further expand the ignoreConfigErrors default.
