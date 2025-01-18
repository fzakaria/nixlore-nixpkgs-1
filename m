From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: 0ad
Date: Sat, 18 Jan 2025 19:49:15 +0000
Message-ID: <370584.c2599855524@nixpkgs.nixlore.dev>
In-Reply-To: <370584@nixpkgs.nixlore.dev>
References: <370584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370584#issuecomment-2599855524
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled over it myself,

The excerpt is a warning (probably not the problem) ... the build fails earlier:
```
idn_win32.c
../../contrib/libzip/zip_close.c: In function '_zip_create_temp_output':
../../contrib/libzip/zip_close.c:621:9: error: implicit declaration of function 'close'; did you mean 'pclose'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  621 |         close(tfd);
      |         ^~~~~
      |         pclose
../../contrib/libzip/mkstemp.c: In function '_zip_mkstemp':
../../contrib/libzip/mkstemp.c:76:15: error: implicit declaration of function 'getpid' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   76 |         pid = getpid();
      |               ^~~~~~
make[1]: *** [zip-lib.make:315: obj/Release/zip-lib/zip_close.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [zip-lib.make:303: obj/Release/zip-lib/mkstemp.o] Error 1
../../contrib/libzip/zip_fdopen.c: In function 'zip_fdopen':
../../contrib/libzip/zip_fdopen.c:62:13: error: implicit declaration of function 'dup' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   62 |     if ((fd=dup(fd_orig)) < 0) {
      |             ^~~
../../contrib/libzip/zip_fdopen.c:68:9: error: implicit declaration of function 'close'; did you mean 'pclose'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   68 |         close(fd);
      |         ^~~~~
      |         pclose

```
close, getpid, dup ... those should be available and it's probably a missing #include<> for the appropriate header and a -werror in the cflags. Easy to fix I think, I'll give it a try and start a PR when I have something working and halfway presentable (lets say better than just disabling all warnings).

EDIT: also, why is it trying to build its own libzip?
