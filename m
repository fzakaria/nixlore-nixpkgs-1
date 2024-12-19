From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxManualConfig: forbid config errors on aarch64
Date: Thu, 19 Dec 2024 09:44:39 +0000
Message-ID: <366004.rc1891478504@nixpkgs.nixlore.dev>
In-Reply-To: <366004.patch.b44d3eaad884@nixpkgs.nixlore.dev>
References: <366004@nixpkgs.nixlore.dev> <366004.patch.b44d3eaad884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366004#discussion_r1891478504
X-GitHub-Login: K900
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

Can we make this a normal platform check or something? It took me a bit to figure out why `pc` is here.
