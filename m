From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs_2_2: 2.2.3 -> 2.2.4; zfs_unstable: 2.2.3-unstable-2024-04-09 -> 2.2.4; python3Packages.py-libzfs: 22.12.4.2 -> 24.04.0
Date: Mon, 06 May 2024 14:18:39 +0000
Message-ID: <308642.rc1591083979@nixpkgs.nixlore.dev>
In-Reply-To: <308642.rc1590922319@nixpkgs.nixlore.dev>
References: <308642@nixpkgs.nixlore.dev> <308642.rc1590922319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308642#discussion_r1591083979
X-GitHub-Login: amarshall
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

I’m not sure how this is related to this PR—consider making a new issue to discuss. Anyway:

Using `zfs_unstable` does not imply `linuxPackages_latest` can be used, nor does using `zfs` imply it cannot be used. Instead I suggest using `config.boot.zfs.package.passthru.latestCompatibleLinuxPackages` to determine this.
