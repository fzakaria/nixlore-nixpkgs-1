From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: dynamically determine latestCompatibleLinuxPackages
Date: Wed, 28 Aug 2024 23:38:39 +0000
Message-ID: <337933.rc1735394445@nixpkgs.nixlore.dev>
In-Reply-To: <337933.patch.7fa05c77b7d5@nixpkgs.nixlore.dev>
References: <337933@nixpkgs.nixlore.dev> <337933.patch.7fa05c77b7d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337933#discussion_r1735394445
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -235,7 +241,7 @@ let
>        mainProgram = "zfs";
>        # If your Linux kernel version is not yet supported by zfs, try zfs_unstable.
>        # On NixOS set the option `boot.zfs.package = pkgs.zfs_unstable`.
> -      broken = buildKernel && (kernelCompatible != null) && !kernelCompatible;
> +      broken = buildKernel && (kernelCompatible kernel != null) && !(kernelCompatible kernel);

I think the original `kernelCompatible != null` check should be left as-is since `kernelCompatible` is an optional attribute.
