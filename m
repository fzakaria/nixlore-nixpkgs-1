From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gcc6,gcc6Stdenv,gfortran6,gcj}: drop
Date: Sat, 14 Sep 2024 02:39:28 +0000
Message-ID: <341714.rc1759647048@nixpkgs.nixlore.dev>
In-Reply-To: <341714.patch.de4388c60989@nixpkgs.nixlore.dev>
References: <341714@nixpkgs.nixlore.dev> <341714.patch.de4388c60989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341714#discussion_r1759647048
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -266,35 +263,8 @@ in
> [...]
>    (./. + "/${majorVersion}/0001-Fix-build-for-glibc-2.31.patch")
>  ]
> -++ optional ((is6 || is7) && targetPlatform.libc == "musl" && targetPlatform.isx86_32) (fetchpatch {
> +++ optional (is7 && targetPlatform.libc == "musl" && targetPlatform.isx86_32) (fetchpatch {
>    url = "https://git.alpinelinux.org/aports/plain/main/gcc/gcc-6.1-musl-libssp.patch?id=5e4b96e23871ee28ef593b439f8c07ca7c7eb5bb";
>    sha256 = "1jf1ciz4gr49lwyh8knfhw6l5gvfkwzjy90m7qiwkcbsf4a3fqn2";
>  })
> -++ optional ((is6 || is7 || is8) && !atLeast9 && targetPlatform.libc == "musl") ./libgomp-dont-force-initial-exec.patch

Whoops, need to fix this tomorrow.
