From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Wed, 04 Dec 2024 05:10:24 +0000
Message-ID: <361461.rc1868727233@nixpkgs.nixlore.dev>
In-Reply-To: <361461.rc1867808080@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev> <361461.rc1867808080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r1868727233
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -45,6 +45,10 @@
>    # Include support for various filesystems and tools to create / manipulate them.
>    boot.supportedFilesystems =
>      [ "btrfs" "cifs" "f2fs" "ntfs" "vfat" "xfs" ] ++
> +    # FIXME: Change the test condition to
> +    # config.boot.kernelPackages.kernel.kernelAtLeast "6.7"
> +    # when bcachefs module no longer defaults to latest kernel

Currently, since Linux 6.12 is not yet the default pkgs.linuxPackages, bcachefs module will [set the default kernel to pkgs.linuxPackages_latest](https://github.com/NixOS/nixpkgs/blob/50bb98b521635b4c227933eefe30c6d800ae719d/nixos/modules/tasks/filesystems/bcachefs.nix#L140). So right now we only enable it if the user is actually building an image with latest kernel.
