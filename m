From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: enable-libstdcxx-time in stdcxx
Date: Thu, 18 Jan 2024 10:06:27 +0000
Message-ID: <275716.c1898169983@nixpkgs.nixlore.dev>
In-Reply-To: <275716@nixpkgs.nixlore.dev>
References: <275716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275716#issuecomment-1898169983
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nanosleep()` is a `glibc` function. I wonder if your fix belongs to the other place. Can you share a breaking derivation to poke at?

I think that setting the flag is a no-op today at least on `glibc`.

According to the doc:
- https://gcc.gnu.org/onlinedocs/libstdc++/manual/api.html "The --enable-libstdcxx-time configure option becomes unnecessary given a sufficiently recent glibc. "
- https://gcc.gnu.org/onlinedocs/libstdc++/manual/configure.html

According to the implementation: https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=libstdc%2B%2B-v3/acinclude.m4;h=f9ba7ef744b0c24882924e86d130a105739a3a3f;hb=HEAD#l1748

```
   if test x"$enable_libstdcxx_time" = x"auto"; then
       gnu* | linux* | kfreebsd*-gnu | knetbsd*-gnu)
         # Don't use link test for freestanding library, in case gcc_no_link=yes
         if test x"$is_hosted" = xyes; then
           # Versions of glibc before 2.17 needed -lrt for clock_gettime.
           AC_SEARCH_LIBS(clock_gettime, [rt])
           if test x"$ac_cv_search_clock_gettime" = x"none required"; then
             ac_has_clock_monotonic=yes
             ac_has_clock_realtime=yes
           fi
         fi
         ac_has_nanosleep=yes
         ac_has_sched_yield=yes
```

According to the config `nanosleep` is already enabled by default:

```
$ grep -R NANOSLEEP $(nix build nixpkgs#stdenv.cc.cc.out --print-out-paths)
/nix/store/s2094dggqjwpd54c08hvkwlv2wszdr5x-gcc-13.2.0/include/c++/13.2.0/x86_64-unknown-linux-gnu/bits/c++config.h:#define _GLIBCXX_USE_NANOSLEEP 1
```
