From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.11] Kernel updates for 2024-04-04
Date: Sun, 07 Apr 2024 21:17:46 +0000
Message-ID: <301641.rc1555088388@nixpkgs.nixlore.dev>
In-Reply-To: <301641.rc1555087298@nixpkgs.nixlore.dev>
References: <301641@nixpkgs.nixlore.dev> <301641.rc1555087298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301641#discussion_r1555088388
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -20,9 +20,7 @@ callPackage ./generic.nix args {
>      then kernel.kernelOlder "6.8"
>      else kernel.kernelOlder "6.2";
>  
> -  latestCompatibleLinuxPackages = if stdenv'.isx86_64 || removeLinuxDRM
> -    then linuxKernel.packages.linux_6_7
> -    else linuxKernel.packages.linux_6_1;

The underlying issue you probably have is documented here: https://nixos.org/manual/nixos/stable/#sec-linux-zfs
Basically, as soon as kernels are EOL, they will be removed.
It's usually the best to stick to a kernel with longterm support when using ZFS.
