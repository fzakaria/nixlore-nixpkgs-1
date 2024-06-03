From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: fix submodule clone
Date: Mon, 03 Jun 2024 14:38:18 +0000
Message-ID: <316878.rc1624578344@nixpkgs.nixlore.dev>
In-Reply-To: <316878.patch.bc3c8b1be829@nixpkgs.nixlore.dev>
References: <316878@nixpkgs.nixlore.dev> <316878.patch.bc3c8b1be829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316878#discussion_r1624578344
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -68,12 +79,16 @@ stdenv.mkDerivation {
> [...]
> +    substituteInPlace utils/ppmtolss16 --replace-fail /usr/bin/perl $(type -P perl)
>  
>      # fix tests
>      substituteInPlace tests/unittest/include/unittest/unittest.h \
> -      --replace /usr/include/ ""
> +      --replace-fail /usr/include/ ""
> +
> +    # needs to be manually put in place because submodule hash contains an extra g in the beginning gd34132e

I'm not sure the `g` is the problem here: the error message in the current behavior has `fatal: Fetched in submodule path 'gnu-efi', but it did not contain d34132e62f666904158c7ec2f1eef5a9d5281c36. Direct fetching of that commit failed.`, so it seems to get the git hash just fine.
