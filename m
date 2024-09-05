From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.05] {zfs,zfsUnstable}: 2.2.4 -> 2.2.5
Date: Thu, 05 Sep 2024 21:18:35 +0000
Message-ID: <339180.rc1746168804@nixpkgs.nixlore.dev>
In-Reply-To: <339180.patch.adc58a51f845@nixpkgs.nixlore.dev>
References: <339180@nixpkgs.nixlore.dev> <339180.patch.adc58a51f845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339180#discussion_r1746168804
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/2_2.nix b/pkgs/os-specific/linux/zfs/2_2.nix
> @@ -14,17 +14,17 @@ callPackage ./generic.nix args {
>    # this attribute is the correct one for this package.
>    kernelModuleAttribute = "zfs_2_2";
>    # check the release notes for compatible kernels
> -  kernelCompatible = kernel.kernelOlder "6.9";
> +  kernelCompatible = kernel.kernelOlder "6.11";

2.2.5 does not officially support 6.10, max is 6.9. (so this should be `kernelOlder "6.10"`).
