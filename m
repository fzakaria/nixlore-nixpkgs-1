From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs_2_2: 2.2.3 -> 2.2.4; zfs_unstable: 2.2.3-unstable-2024-04-09 -> 2.2.4; python3Packages.py-libzfs: 22.12.4.2 -> 24.04.0
Date: Mon, 06 May 2024 12:02:51 +0000
Message-ID: <308642.rc1590922319@nixpkgs.nixlore.dev>
In-Reply-To: <308642.patch.2cbe0633194e@nixpkgs.nixlore.dev>
References: <308642@nixpkgs.nixlore.dev> <308642.patch.2cbe0633194e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308642#discussion_r1590922319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -16,19 +16,19 @@ callPackage ./generic.nix args {
> [...]
> 
>    # this package should point to a version / git revision compatible with the latest kernel release
>    # IMPORTANT: Always use a tagged release candidate or commits from the
>    # zfs-<version>-staging branch, because this is tested by the OpenZFS
>    # maintainers.
> -  version = "2.2.3-unstable-2024-04-09";
> -  rev = "28520cad2500b60ce8653e431990e33f77ff08f7";
> +  version = "2.2.4";

Since https://github.com/NixOS/nixpkgs/commit/1f32eb724ddc9e27573266756c390a6bdcca4439#diff-fbbd794729847fb904a20232b805e7dd5781e14f8b66654d6afb59220a649cbcR214 we no longer can check enableUnstable if zfs unstable is used. Before this PR I've used ``(!config.boot.zfs.enabled || config.boot.zfs.package == pkgs.zfs_unstable)`` to check if linuxPackages_latest can be used, but now I need to add another condition if pkgs.zfs and pkgs.zfs_unstable are equal. IMO it was mistake to drop enableUnstable and require people to do Kaffeesatzläserei.
