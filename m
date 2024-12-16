From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Mon, 16 Dec 2024 15:10:13 +0000
Message-ID: <352399.rc1886985868@nixpkgs.nixlore.dev>
In-Reply-To: <352399.rc1886809338@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev> <352399.rc1886809338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#discussion_r1886985868
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -46,7 +46,9 @@ let
>        extraLongDescription ? "",
>        extraPatches ? [ ],
>        rev ? "zfs-${version}",
> -      kernelCompatible ? null,
> +      kernelMinSupportedMajorMinor,
> +      kernelMaxSupportedMajorMinor,
> +      kernelMaxBuildableMajorMinor ? kernelMaxSupportedMajorMinor, # Only use for pre-release ZFS

We could, but I suppose it’s useful to be able to mark as broken when it fails to build at all on newer Kernel versions, even on zfs_unstable. At least, this is what the previous `kernelCompatible` meant for zfs_unstable.
