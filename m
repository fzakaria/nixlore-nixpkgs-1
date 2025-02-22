From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avfs: 1.1.5 -> 1.2.0
Date: Sat, 22 Feb 2025 04:31:53 +0000
Message-ID: <384091.r2634694978@nixpkgs.nixlore.dev>
In-Reply-To: <384091@nixpkgs.nixlore.dev>
References: <384091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384091#pullrequestreview-2634694978
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../include -I../include -I../zlib -I../bzlib -D_FILE_OFFSET_BITS=64 -D_REENTRANT -D_POSIX_PTHREAD_SEMANTICS -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/slxrcz638vcrykjn9s8bddffqi0mcgpi-macfuse-stubs-4.8.0/include/fuse -I/nix/store/khyxzp517s1cbdj3rrk05fym2xqgyz4n-xz-5.6.4-dev/include -DBZ_NO_STDIO -D_FILE_OFFSET_BITS=64 -D_REENTRANT -D_POSIX_PTHREAD_SEMANTICS -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/slxrcz638vcrykjn9s8bddffqi0mcgpi-macfuse-stubs-4.8.0/include/fuse -I/nix/store/khyxzp517s1cbdj3rrk05fym2xqgyz4n-xz-5.6.4-dev/include -Wall -g -Wall -g -c zread.c  -fno-common -DPIC -o .libs/zread.o
       > In file included from zread.c:11:
       > In file included from ../zlib/zlib.h:51:
       > ../zlib/zconf.h:269:12: error: unknown type name 'z_Byte'
       >   269 |    typedef Byte  FAR Bytef;
       >       |            ^
       > ../zlib/zconf.h:48:17: note: expanded from macro 'Byte'
       >    48 | #  define Byte          z_Byte
       >       |                         ^
       > zread.c:402:26: warning: incompatible pointer types initializing 'const unsigned char *' with an expression of type 'z_Bytef *' (aka 'int *') [-Wincompatible-pointer-types]
       >   402 |     const unsigned char *buf = fil->s.next_in;
       >       |                          ^     ~~~~~~~~~~~~~~
       > zread.c:543:11: warning: incompatible pointer types assigning to 'unsigned char *' from 'z_Bytef *' (aka 'int *') [-Wincompatible-pointer-types]
       >   543 |     start = fil->s.next_out;
       >       |           ^ ~~~~~~~~~~~~~~~
       > zread.c:552:71: error: 'z_Bytef *' (aka 'int *') and 'unsigned char *' are not pointers to compatible types
       >   552 |             fil->s.adler = crc32(fil->s.adler, start, fil->s.next_out - start);
       >       |                                                       ~~~~~~~~~~~~~~~ ^ ~~~~~
       > 2 warnings and 2 errors generated.
```
guessing due to macos
