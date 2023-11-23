From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: backport patches for block cloning tunable and default disable; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Thu, 23 Nov 2023 19:27:48 +0000
Message-ID: <269465.rc1403684056@nixpkgs.nixlore.dev>
In-Reply-To: <269465.rc1403650590@nixpkgs.nixlore.dev>
References: <269465@nixpkgs.nixlore.dev> <269465.rc1403650590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269465#discussion_r1403684056
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -25,4 +25,12 @@ callPackage ./generic.nix args {
>    version = "2.2.0";
>  
>    sha256 = "sha256-s1sdXSrLu6uSOmjprbUa4cFsE2Vj7JX5i75e4vRnlvg=";
> +
> +  extraPatches = [
> +    ./brt-tunable.patch

The pool feature will still be enabled, instead `/sys/module/zfs/parameters/zfs_bclone_enabled` will be available and `0`.

It’s a bit tricky since with https://github.com/NixOS/nixpkgs/pull/269452 we will have a variant where we expect it to not be present at all (so we should handle that), but also vanilla 2.2.0 won’t have it either—but then we want to fail if it’s not present. From initial glance, makeZfsTest makes it a bit tricky to switch on the version… I guess could switch on the version in the test itself?
