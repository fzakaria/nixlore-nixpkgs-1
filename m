From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix clang-19 build
Date: Fri, 03 Jan 2025 05:48:29 +0000
Message-ID: <370176.rc1901485706@nixpkgs.nixlore.dev>
In-Reply-To: <370176.rc1901430437@nixpkgs.nixlore.dev>
References: <370176@nixpkgs.nixlore.dev> <370176.rc1901430437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370176#discussion_r1901485706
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

so can also just replace `Lcomplex.h` with `<complex>` and add operators with `complex<double>` and an int. nothing seems to be doing anything with a complex and a `long` or `long long` (I added operators with no definitions and didn't get a link errors.
```c++
inline Complex operator* (const Complex &l, int r) { return l  * double(r); }
inline Complex operator/ (const Complex &l, int r) { return l  / double(r); }
inline Complex operator+ (const Complex &l, int r) { return l  + double(r); }
inline Complex operator- (const Complex &l, int r) { return l  - double(r); }
inline bool    operator==(const Complex &l, int r) { return l == double(r); }
inline bool    operator!=(const Complex &l, int r) { return l != double(r); }

inline Complex operator*(int l, const Complex &r) { return r * l; }
inline Complex operator+(int l, const Complex &r) { return r + l; }

inline Complex operator/(int l, const Complex &r) { return double(l) / r; }
inline Complex operator-(int l, const Complex &r) { return double(l) - r; }
```
