From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 2.2.3-unstable-2024-02-12 -> 2.2.3
Date: Mon, 26 Feb 2024 03:11:35 +0000
Message-ID: <291402.rc1501999467@nixpkgs.nixlore.dev>
In-Reply-To: <291402.rc1501993460@nixpkgs.nixlore.dev>
References: <291402@nixpkgs.nixlore.dev> <291402.rc1501993460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291402#discussion_r1501999467
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -17,7 +17,7 @@ callPackage ./generic.nix args {
>    # check the release notes for compatible kernels
>    kernelCompatible =
>      if stdenv'.isx86_64 || removeLinuxDRM
> -    then kernel.kernelOlder "6.9"
> +    then kernel.kernelOlder "6.8"

IMO, we either align with released Kernels and what upstream zfs claims to support, or we should just make zfsUnstable have `kernelCompatible = true` (as it is unstable, after all). Between those two is murky. Further, there is at least one [open PR](https://github.com/openzfs/zfs/pull/15931) upstream for functional fix for 6.8 rc release, so even if it compiles, it might have functional regressions.
