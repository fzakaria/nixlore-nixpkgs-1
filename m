From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erofs-utils: enable lzma by default and enable zstd by default
Date: Tue, 25 Feb 2025 12:51:12 +0000
Message-ID: <384970.rc1969720970@nixpkgs.nixlore.dev>
In-Reply-To: <384970.rc1969451264@nixpkgs.nixlore.dev>
References: <384970@nixpkgs.nixlore.dev> <384970.rc1969451264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384970#discussion_r1969720970
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/erofs-utils/package.nix b/pkgs/by-name/er/erofs-utils/package.nix
> @@ -9,10 +9,10 @@
>    lz4,
>    xz,
>    zlib,
> +  zstd,
>    libselinux,
>    fuseSupport ? stdenv.hostPlatform.isLinux,
>    selinuxSupport ? false,
> -  lzmaSupport ? false,

We could detect the presence of the flag and warn if it's there and say it doesn't do anything anymore. Probably nice to not cause eval failures for awhile, but yeah kinda silly having it there now that I think about it, this took isn't something you would typically deploy to the final system, so not really a sense in trying to slim it down.
