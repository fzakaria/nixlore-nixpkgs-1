From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix clang-19 build
Date: Fri, 03 Jan 2025 09:36:44 +0000
Message-ID: <370176.rc1901611507@nixpkgs.nixlore.dev>
In-Reply-To: <370176.rc1901430437@nixpkgs.nixlore.dev>
References: <370176@nixpkgs.nixlore.dev> <370176.rc1901430437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370176#discussion_r1901611507
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcalc/package.nix b/pkgs/by-name/lc/lcalc/package.nix
> @@ -19,6 +19,14 @@ stdenv.mkDerivation rec {
> [...]
> +  # workaround for vendored GCC 3.5 <complex>
> +  # https://gitlab.com/sagemath/lcalc/-/issues/16
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-D_GLIBCXX_COMPLEX"
> +    "-D_LIBCPP_COMPLEX"
> +    "-D_LIBCPP___FWD_COMPLEX_H"
> +  ];
> +

it only breaks with clang / libc++ so gcc / libstd++ is fine.  will setup a PR in a little bit.
