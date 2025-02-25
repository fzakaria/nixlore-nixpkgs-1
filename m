From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erofs-utils: enable lzma by default and enable zstd by default
Date: Tue, 25 Feb 2025 10:07:37 +0000
Message-ID: <384970.rc1969451264@nixpkgs.nixlore.dev>
In-Reply-To: <384970.patch.07d7d24745a9@nixpkgs.nixlore.dev>
References: <384970@nixpkgs.nixlore.dev> <384970.patch.07d7d24745a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384970#discussion_r1969451264
X-GitHub-Login: arianvp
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

I guess this is technically a breaking change if people were passing in `lzmaSupport = true;` ? do we wanna keep the flag for backwards-compatibility?
