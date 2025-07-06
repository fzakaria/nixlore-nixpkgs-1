From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Sun, 06 Jul 2025 11:59:59 +0000
Message-ID: <421115.rc2188216748@nixpkgs.nixlore.dev>
In-Reply-To: <421115.rc2188197217@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev> <421115.rc2188197217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#discussion_r2188216748
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -95,6 +95,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    #      > /nix/store/[...]-gcc-15.1.0/include/c++/15.1.0/cstddef:81:21: error: redefinition of 'struct std::__byte_operand<unsigned char>'
> +    #      >    81 |   template<> struct __byte_operand<unsigned char> { using __type = byte; };
> +    #      >       |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +    #      > /nix/store/[...]-gcc-15.1.0/include/c++/15.1.0/cstddef:78:21: note: previous definition of 'struct std::__byte_operand<unsigned char>'
> +    #      >    78 |   template<> struct __byte_operand<bool> { using __type = byte; };
> +    #
> +    ++ [
> +      "cf_cv_type_of_bool=bool"

Also, am I holding this wrong or is this also failing to compile with `nom build -f. ncurses --arg stdenv 'with import ./. {}; gcc15Stdenv'`
```
ncurses> gcc -DHAVE_CONFIG_H -DBUILDING_NCURSES -I../ncurses -I. -I../include -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -DNDEBUG --param max-inline-insns-single=1200  -fPIC -c ../ncurses/./widechar/charable.c -o ../obj_s/charable.o
ncurses> In file included from ../ncurses/curses.priv.h:376,
ncurses>                  from ../ncurses/./base/lib_endwin.c:44:
ncurses> ../include/curses.h:286:9: error: unknown type name 'bool'
ncurses>   286 | typedef bool NCURSES_BOOL;
ncurses>       |         ^~~~
ncurses> ../include/curses.h:266:1: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
ncurses>   265 | #include <stddef.h>     /* we want wchar_t */
ncurses>   +++ |+#include <stdbool.h>
ncurses>   266 | #endif
```
