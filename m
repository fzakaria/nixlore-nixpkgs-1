From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: update latestCompatibleLinuxPackages
Date: Mon, 26 Feb 2024 15:05:02 +0000
Message-ID: <291547.rc1502762372@nixpkgs.nixlore.dev>
In-Reply-To: <291547.rc1502753683@nixpkgs.nixlore.dev>
References: <291547@nixpkgs.nixlore.dev> <291547.rc1502753683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291547#discussion_r1502762372
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -15,14 +14,9 @@ callPackage ./generic.nix args {
>    # this attribute is the correct one for this package.
>    kernelModuleAttribute = "zfsUnstable";
>    # check the release notes for compatible kernels
> -  kernelCompatible =
> -    if stdenv'.isx86_64 || removeLinuxDRM
> -    then kernel.kernelOlder "6.9"
> -    else kernel.kernelOlder "6.2";
> +  kernelCompatible = kernel.kernelOlder "6.9";

Yeah, we'll get a conflict when one of these PRs merges.  It's an orthogonal change though.
