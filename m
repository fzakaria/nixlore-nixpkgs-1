From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xjobs: 20200726 -> 20250209
Date: Sat, 21 Jun 2025 17:54:04 +0000
Message-ID: <414389.rc2160101157@nixpkgs.nixlore.dev>
In-Reply-To: <414389.patch.dfcfc6c1c0e3@nixpkgs.nixlore.dev>
References: <414389@nixpkgs.nixlore.dev> <414389.patch.dfcfc6c1c0e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414389#discussion_r2160101157
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xj/xjobs/package.nix b/pkgs/by-name/xj/xjobs/package.nix
> @@ -8,45 +8,52 @@
> [...]
> -    url = "mirror://sourceforge//xjobs/files/xjobs-${version}.tgz";
> -    sha256 = "0ay6gn43pnm7r1jamwgpycl67bjg5n87ncl27jb01w2x6x70z0i3";
> +    url = "mirror://sourceforge//xjobs/files/xjobs-${finalAttrs.version}.tgz";
> +    hash = "sha256-I7Vu7NunJEE4ioLap+GPnqIG2jfzSx6Wj2dOQmb9vuk=";
>    };
> 
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    sed -i '/#include <stdio.h>/a #include <signal.h>' jobctrl.c

Can you use `substituteInPlace` instead please?
