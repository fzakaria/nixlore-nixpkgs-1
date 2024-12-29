From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dict
Date: Sun, 29 Dec 2024 21:51:29 +0000
Message-ID: <368885.c2564847102@nixpkgs.nixlore.dev>
In-Reply-To: <368885@nixpkgs.nixlore.dev>
References: <368885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368885#issuecomment-2564847102
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure that PR fixes everything.  I just tried to pull in your PR branch to test this and it's still apparently failing with most of the same build errors:

```
error: builder for '/nix/store/y4s6ci9cmvn23mbgb96gnv4kg0wk23r9-dictd-1.13.3.drv' failed with exit code 2;
       last 25 log lines:
       >       |                                            ^~~~~~
       > daemon.c: In function 'dict_daemon':
       > daemon.c:1507:20: warning: unused variable 'h' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
       >  1507 |    struct hostent *h;
       >       |                    ^
       > dict.c: In function 'client_get_banner.part.0':
       > dict.c:1242:18: warning: '%s' directive output may be truncated writing up to 2047 bytes into a region of size 255 [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat-truncation=-Wformat-truncation=8;;]
       >  1230 |    return buffer;
       >       |           ~~~~~~
       > ......
       >  1242 |              "%s %s/rf on %s %s", err_program_name (), id_string (),
       >       |                  ^~
       > In file included from /nix/store/lw21wr626v5sdcaxxkv2k4zf1121hfc9-glibc-2.40-36-dev/include/stdio.h:970,
       >                  from dictP.h:157,
       >                  from dict.h:24,
       >                  from dict.c:21:
       > In function 'snprintf',
       >     inlined from 'client_get_banner.part.0' at dict.c:1241:4:
       > /nix/store/lw21wr626v5sdcaxxkv2k4zf1121hfc9-glibc-2.40-36-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output 10 or more bytes (assuming 2185) into a destination of size 256
       >    68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    69 |                                    __glibc_objsize (__s), __fmt,
       >       |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    70 |                                    __va_arg_pack ());
       >       |                                    ~~~~~~~~~~~~~~~~~
       For full logs, run 'nix log /nix/store/y4s6ci9cmvn23mbgb96gnv4kg0wk23r9-dictd-1.13.3.drv'.
```

Full build failure log at https://gist.github.com/nipsy/44c2b33ffcaa19d61ed0d904e6850926.
