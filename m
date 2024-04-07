From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.11] Kernel updates for 2024-04-04
Date: Sun, 07 Apr 2024 21:20:25 +0000
Message-ID: <301641.rc1555088838@nixpkgs.nixlore.dev>
In-Reply-To: <301641.rc1555087298@nixpkgs.nixlore.dev>
References: <301641@nixpkgs.nixlore.dev> <301641.rc1555087298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301641#discussion_r1555088838
X-GitHub-Login: motiejus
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

My host is running 6.1, which is LTS. This commit bumps it to 6.6, which is not supported by OpenZFS on arm64.

And according to the docs, `boot.kernelPackages = pkgs.zfs.latestCompatibleLinuxPackages;` should work?
