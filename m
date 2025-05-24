From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.22.5 -> 0.25
Date: Sat, 24 May 2025 04:27:41 +0000
Message-ID: <405793.c2906387352@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2906387352
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stdenv fails to build on darwin:
> 
> ```shell
> clang -DHAVE_CONFIG_H -I. -I..  -Iglib -DIN_LIBTEXTSTYLE -DLIBXML_STATIC    -I./libcroco  -DDEPENDS_ON_LIBICONV=1   -g -O2 -w -c iconv-ostream.c
> iconv-ostream.c:297:3: error: incompatible function pointer types initializing 'void (*)(iconv_ostream_t, ostream_flush_scope_t)' (aka 'void (*)(struct any_ostream_representation *, ostream_flush_scope_t)') with an expression of type 'void (iconv_ostream_t)' (aka 'void (struct any_ostream_representation *)') [-Wincompatible-function-pointer-types]
>   297 |   iconv_ostream__flush,
>       |   ^~~~~~~~~~~~~~~~~~~~
> 1 error generated.
> make[4]: *** [Makefile:10540: config.h] Error 1
> make[4]: Leaving directory '/private/tmp/nix-build-gettext-0.25.drv-0/gettext-0.25/libtextstyle/lib'
> make[3]: *** [Makefile:2499: all-recursive] Error 1
> make[3]: Leaving directory '/private/tmp/nix-build-gettext-0.25.drv-0/gettext-0.25/libtextstyle'
> make[2]: *** [Makefile:2427: all] Error 2
> make[2]: Leaving directory '/private/tmp/nix-build-gettext-0.25.drv-0/gettext-0.25/libtextstyle'
> make[1]: *** [Makefile:414: all-recursive] Error 1
> make[1]: Leaving directory '/private/tmp/nix-build-gettext-0.25.drv-0/gettext-0.25'
> make: *** [Makefile:370: all] Error 2
> ```

Hmm, I don't have a MacBook, feel free to commit to my branch.
