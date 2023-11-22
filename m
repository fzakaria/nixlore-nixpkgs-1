From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: fix risc-v build failure
Date: Wed, 22 Nov 2023 12:43:24 +0000
Message-ID: <268755.rc1401990215@nixpkgs.nixlore.dev>
In-Reply-To: <268755.rc1401981347@nixpkgs.nixlore.dev>
References: <268755@nixpkgs.nixlore.dev> <268755.rc1401981347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268755#discussion_r1401990215
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -138,6 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "CFLAGS=-D_FILE_OFFSET_BITS=64"
>      "CXXFLAGS=-D_FILE_OFFSET_BITS=64"
>    ]
> +  # Workaround missing atomic ops with gcc <13

The workaround is not harmful when using gcc 13, just unnecessary. I'll remove it from cmake and everywhere else after we switch to gcc 13
