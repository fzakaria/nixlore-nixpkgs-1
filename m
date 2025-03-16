From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erofs-utils: enable lzma by default and enable zstd by default
Date: Sun, 16 Mar 2025 17:43:58 +0000
Message-ID: <384970.rc1997670071@nixpkgs.nixlore.dev>
In-Reply-To: <384970.rc1969451264@nixpkgs.nixlore.dev>
References: <384970@nixpkgs.nixlore.dev> <384970.rc1969451264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384970#discussion_r1997670071
X-GitHub-Login: nikstur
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

I think this might be overkill. I'd just drop the flag. People that do this override can probably easily figure out how to fix their eval error (and I doubt it's many that do it anyways).
