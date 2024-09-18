From: "apt-install-coffee" <apt-install-coffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: add musl compatibility patches
Date: Wed, 18 Sep 2024 03:40:24 +0000
Message-ID: <342711.rc1764348535@nixpkgs.nixlore.dev>
In-Reply-To: <342711@nixpkgs.nixlore.dev>
References: <342711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342711#discussion_r1764348535
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
> @@ -56,6 +56,18 @@ stdenv.mkDerivation rec {
> [...]
> +      hash = "sha256-wsyioRjzs1PObMHwYgf5h/Ngv+s5MPsroAuUNGs9lR0=";
> +    })
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/void-linux/void-packages/bb636cdb1b274f44d92b1cb2fdf0dff6079f97aa/srcpkgs/nfs-utils/patches/musl-svcgssd-sysconf.patch";
> +      hash = "sha256-3TXgqswxlhFqXRPcjwo4MdqlTYl+dWVaa0E5r9Mnw18=";
> +    })
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/void-linux/void-packages/bb636cdb1b274f44d92b1cb2fdf0dff6079f97aa/srcpkgs/nfs-utils/patches/musl-fix_long_unsigned_int.patch";

For some pkgs we have patches adding  _GNU_SOURCE like this, but for others we add it via env.NIX_CFLAGS_COMPILE. I am happy to change the approach to the latter, but I couldn't see if there is a canonical way we want to make this kind of change in nixpkgs.
