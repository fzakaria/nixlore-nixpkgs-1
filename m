From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Tue, 07 Nov 2023 16:37:04 +0000
Message-ID: <265935.rc1385222496@nixpkgs.nixlore.dev>
In-Reply-To: <265935.rc1385071196@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.rc1385071196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1385222496
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -408,10 +409,24 @@ lib.pipe ((callFile ./common/builder.nix {}) ({
> [...]
>    } // lib.optionalAttrs (!atLeast11) {
> -    badPlatforms = if !is49 then [ "aarch64-darwin" ] else lib.platforms.darwin;
> +    badPlatforms = if !(is48 || is49) then [ "aarch64-darwin" ] else lib.platforms.darwin;
>    };
> -} // optionalAttrs is7 {
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isClang && langFortran) "-Wno-unused-command-line-argument";
> +} // optionalAttrs (!atLeast11 && stdenv.cc.isClang) {
> +  NIX_CFLAGS_COMPILE = toString (

I tried that while working on the changes, but `NIX_CFLAGS_COMPILE` was not actually changed in the build environment. I had to set it without its being in `env`.

With `env.NIX_CFLAGS_COMPILE`:
```console
$  nix develop .#gcc6.cc --system x86_64-darwin
$ echo $NIX_CFLAGS_COMPILE
-frandom-seed=g6k214574k -isystem /nix/store/yyybdg99fjbhxghyxwnkbbq2iss1dvly-libcxx-16.0.6-dev/include -isystem /nix/store/d68jbjb761x6j2gbzzq3117m57xcdgwm-libcxxabi-16.0.6-dev/include -isystem /nix/store/k3cg3nvznvgng93snl331z4y90ww6na4-compiler-rt-libc-16.0.6-dev/include -isystem /nix/store/sygfmbcxvyjrgxvbp5cwasls11yw8dmb-gettext-0.21.1/include -isystem /nix/store/as5y9kjbpyhwkblgf1mmk3h86jh14b6a-libxcrypt-4.4.36/include -isystem /nix/store/ba0sq1kx8gpclls6jxc2qjmgx8rrwfsz-gmp-with-cxx-6.3.0-dev/include -isystem /nix/store/v1dvy52akzr2clnxdigvhdn8ffsiqy1k-mpfr-4.2.1-dev/include -isystem /nix/store/vv3q91zwa9phf9ay3mv6z6fdlkkw797d-libmpc-1.3.1/include -isystem /nix/store/s3h8gzbsrb8dgr5xr279caysasq25apm-zlib-1.3-dev/include -iframework /nix/store/wmwk0ak7yhyg1prfridkr46hgdai6axv-swift-corefoundation-unstable-2018-09-14/Library/Frameworks -isystem /nix/store/yyybdg99fjbhxghyxwnkbbq2iss1dvly-libcxx-16.0.6-dev/include -isystem /nix/store/d68jbjb761x6j2gbzzq3117m57xcdgwm-libcxxabi-16.0.6-dev/include -isystem /nix/store/k3cg3nvznvgng93snl331z4y90ww6na4-compiler-rt-libc-16.0.6-dev/include -isystem /nix/store/sygfmbcxvyjrgxvbp5cwasls11yw8dmb-gettext-0.21.1/include -isystem /nix/store/as5y9kjbpyhwkblgf1mmk3h86jh14b6a-libxcrypt-4.4.36/include -isystem /nix/store/ba0sq1kx8gpclls6jxc2qjmgx8rrwfsz-gmp-with-cxx-6.3.0-dev/include -isystem /nix/store/v1dvy52akzr2clnxdigvhdn8ffsiqy1k-mpfr-4.2.1-dev/include -isystem /nix/store/vv3q91zwa9phf9ay3mv6z6fdlkkw797d-libmpc-1.3.1/include -isystem /nix/store/s3h8gzbsrb8dgr5xr279caysasq25apm-zlib-1.3-dev/include -iframework /nix/store/wmwk0ak7yhyg1prfridkr46hgdai6axv-swift-corefoundation-unstable-2018-09-14/Library/Frameworks
```

With `NIX_CFLAGS_COMPILE`:
```console
$ nix develop .#gcc6.cc --system x86_64-darwin
$ echo $NIX_CFLAGS_COMPILE
-Wno-error=implicit-function-declaration -Wno-error=implicit-int -frandom-seed=86gw70mwck -isystem /nix/store/yyybdg99fjbhxghyxwnkbbq2iss1dvly-libcxx-16.0.6-dev/include -isystem /nix/store/d68jbjb761x6j2gbzzq3117m57xcdgwm-libcxxabi-16.0.6-dev/include -isystem /nix/store/k3cg3nvznvgng93snl331z4y90ww6na4-compiler-rt-libc-16.0.6-dev/include -isystem /nix/store/sygfmbcxvyjrgxvbp5cwasls11yw8dmb-gettext-0.21.1/include -isystem /nix/store/as5y9kjbpyhwkblgf1mmk3h86jh14b6a-libxcrypt-4.4.36/include -isystem /nix/store/ba0sq1kx8gpclls6jxc2qjmgx8rrwfsz-gmp-with-cxx-6.3.0-dev/include -isystem /nix/store/v1dvy52akzr2clnxdigvhdn8ffsiqy1k-mpfr-4.2.1-dev/include -isystem /nix/store/vv3q91zwa9phf9ay3mv6z6fdlkkw797d-libmpc-1.3.1/include -isystem /nix/store/s3h8gzbsrb8dgr5xr279caysasq25apm-zlib-1.3-dev/include -iframework /nix/store/wmwk0ak7yhyg1prfridkr46hgdai6axv-swift-corefoundation-unstable-2018-09-14/Library/Frameworks -isystem /nix/store/yyybdg99fjbhxghyxwnkbbq2iss1dvly-libcxx-16.0.6-dev/include -isystem /nix/store/d68jbjb761x6j2gbzzq3117m57xcdgwm-libcxxabi-16.0.6-dev/include -isystem /nix/store/k3cg3nvznvgng93snl331z4y90ww6na4-compiler-rt-libc-16.0.6-dev/include -isystem /nix/store/sygfmbcxvyjrgxvbp5cwasls11yw8dmb-gettext-0.21.1/include -isystem /nix/store/as5y9kjbpyhwkblgf1mmk3h86jh14b6a-libxcrypt-4.4.36/include -isystem /nix/store/ba0sq1kx8gpclls6jxc2qjmgx8rrwfsz-gmp-with-cxx-6.3.0-dev/include -isystem /nix/store/v1dvy52akzr2clnxdigvhdn8ffsiqy1k-mpfr-4.2.1-dev/include -isystem /nix/store/vv3q91zwa9phf9ay3mv6z6fdlkkw797d-libmpc-1.3.1/include -isystem /nix/store/s3h8gzbsrb8dgr5xr279caysasq25apm-zlib-1.3-dev/include -iframework /nix/store/wmwk0ak7yhyg1prfridkr46hgdai6axv-swift-corefoundation-unstable-2018-09-14/Library/Frameworks
```

Note how with `env.NIX_CFLAGS_COMPILE`, it’s missing the arguments to downgrade those two errors to warnings.
