From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Sat, 25 Jan 2025 19:13:09 +0000
Message-ID: <352399.rc1929595587@nixpkgs.nixlore.dev>
In-Reply-To: <352399.rc1886809338@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev> <352399.rc1886809338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#discussion_r1929595587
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

My initial thought is that it’s just for `zfs_unstable` (as we’ve implicitly had this in the past, but now with this the “…MaxSupported…` is verified against the code, so isn’t sufficient). But I’m also fine with adding it to the wiki, along with the other unsupported-or-not-recommended-but-doable stuff.
