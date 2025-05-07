From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Wed, 07 May 2025 14:19:26 +0000
Message-ID: <392673.c2858778757@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-2858778757
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if this is an improper piggyback, but I'm getting a presumably related error from the other direction on x86_64-linux:

EDIT: I was wrong. Thanks @Cryolitia!
```nix
boot.binfmt = {
  emulatedSystems = [ "aarch64-linux" ];
  preferStaticEmulators = true;
};
```
```
error: builder for '/nix/store/lxxvwf4gp4vm6hhmgh9gh39np6qswidh-libselinux-static-x86_64-unknown-linux-musl-3.8.1.drv' failed with exit code 2;
       last 25 log lines:
       > x86_64-unknown-linux-musl-gcc  -O -Wall -W -Wundef -Wformat-y2k -Wformat-security -Winit-self -Wmissing-include-dirs -Wunused -Wunknown-pragmas -Wstrict-aliasing -Wshadow -Wpointer-arith -Wbad-function-cast -Wcast-align -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wmissing-format-attribute -Wredundant-decls -Wnested-externs -Winline -Winvalid-pch -Wvolatile-register-var -Wdisabled-optimization -Wbuiltin-macro-redefined -Wattributes -Wmultichar -Wdeprecated-declarations -Wdiv-by-zero -Wdouble-promotion -Wendif-labels -Wextra -Wformat-extra-args -Wformat-zero-length -Wformat=2 -Wmultichar -Woverflow -Wpointer-to-int-cast -Wpragmas -Wframe-larger-than=32768 -fstack-protector-all --param=ssp-buffer-size=4 -fexceptions -fasynchronous-unwind-tables -fdiagnostics-show-option -Werror -Wno-aggregate-return -Wlogical-op -Wpacked-bitfield-compat -Wsync-nand -Wcoverage-mismatch -Wcpp -Wformat-contains-nul -Wnormalized=nfc -Wsuggest-attribute=const -Wsuggest-attribute=noreturn -Wsuggest-attribute=pure -Wtrampolines -Wjump-misses-init -Wno-suggest-attribute=pure -Wno-suggest-attribute=const -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wstrict-overflow=5 -fno-semantic-interposition -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I../include -D_GNU_SOURCE -DNO_ANDROID_BACKEND -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 -DPCRE2_STATIC -I/nix/store/cb12gk806kbv8m9rmj363ykvmb7a9bpb-pcre2-static-x86_64-unknown-linux-musl-10.44-dev/include -DHAVE_STRLCPY -DHAVE_REALLOCARRAY  -c -o matchpathcon.o matchpathcon.c
       > matchpathcon.c:270:47: error: '__ino_t' undeclared here (not in a function); did you mean 'ino_t'?
       >   270 | static_assert(sizeof(unsigned long) == sizeof(__ino_t), "inode size mismatch");
       >       |                                               ^~~~~~~
       >       |                                               ino_t
       > matchpathcon.c:270:15: error: expression in static assertion is not an integer
       >   270 | static_assert(sizeof(unsigned long) == sizeof(__ino_t), "inode size mismatch");
       >       |               ^~~~~~
       > In file included from matchpathcon.c:1:
       > matchpathcon.c:271:1: error: static assertion failed: "inode size mismatch"
       >   271 | static_assert(sizeof(unsigned long) == sizeof(uint32_t), "inode size mismatch");
       >       | ^~~~~~~~~~~~~
       > matchpathcon.c:272:39: error: 'ino64_t' undeclared here (not in a function); did you mean 'int64_t'?
       >   272 | static_assert(sizeof(ino_t) == sizeof(ino64_t), "inode size mismatch");
       >       |                                       ^~~~~~~
       >       |                                       int64_t
       > matchpathcon.c:272:15: error: expression in static assertion is not an integer
       >   272 | static_assert(sizeof(ino_t) == sizeof(ino64_t), "inode size mismatch");
       >       |               ^~~~~~
       > matchpathcon.c:273:15: error: expression in static assertion is not an integer
       >   273 | static_assert(sizeof(ino64_t) == sizeof(uint64_t), "inode size mismatch");
       >       |               ^~~~~~
       > make[1]: *** [Makefile:181: matchpathcon.o] Error 1
       > make[1]: Leaving directory '/build/libselinux-3.8.1/src'
       > make: *** [Makefile:54: all] Error 1
       For full logs, run:
         nix log /nix/store/lxxvwf4gp4vm6hhmgh9gh39np6qswidh-libselinux-static-x86_64-unknown-linux-musl-3.8.1.drv
error: 1 dependencies of derivation '/nix/store/n1hqnmgs72b0qdml1qvzxxn1hjyzq9vm-glib-static-x86_64-unknown-linux-musl-2.82.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7zm6fqlsa0g3gfn74g83x3gpwb04155w-qemu-user-static-x86_64-unknown-linux-musl-9.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/in5inwj0kza2f6dw1idzqk1hlsma30vn-X-Restart-Triggers-systemd-binfmt.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c1cay2df6ag68kh0dwmxamk067lqpxf2-nix.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ick9i5h0xphh0bn13hchyx6w7cls6ki3-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/92dvh5i5iawvnzihhc33das75hdiijf4-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mb161f70jdibahz3carnk9v1z83qwnym-nixos-system-nas-25.05.20250507.66b4128.drv' failed to build
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22, NixOS, 25.05 (Warbler), 25.05.20250410.060577c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5hf8lvisl3ny02ass03cifb6ynsl6vin-source`
