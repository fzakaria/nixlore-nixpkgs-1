From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: fix submodule clone
Date: Mon, 03 Jun 2024 15:35:53 +0000
Message-ID: <316878.rc1624665536@nixpkgs.nixlore.dev>
In-Reply-To: <316878.rc1624578344@nixpkgs.nixlore.dev>
References: <316878@nixpkgs.nixlore.dev> <316878.rc1624578344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316878#discussion_r1624665536
X-GitHub-Login: SuperSandro2000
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

Then my best next guess is, that sourceforge is weird. I didn't want to click through many pages to find the old release.
