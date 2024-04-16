From: "neodix42" <neodix42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Tue, 16 Apr 2024 18:39:41 +0000
Message-ID: <288624.c2059715621@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2059715621
X-GitHub-Login: neodix42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it usually happens, we can't replace readline with libedit that easy...

I did some analysis around readline.pc file.

I noticed that if readline is taken from the nix repository (musl or glibc) after compilation it does not have any readline.pc file under /nix/store/..../lib/pkgconfig directory.
So I decided to compile gnu readline manually :
```

{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
, stdenv ? pkgs.stdenv
, fetchgit ? pkgs.fetchgit
}:

stdenv.mkDerivation rec {
  name = "gnureadlinemy";

  src = fetchgit {
    url = "https://git.savannah.gnu.org/git/readline.git";
    rev = "refs/tags/readline-8.2";
    sha256 = "sha256-AT0WVrqbenjCFFo2mS/om3Y5jIRSJe4V8IEOyw324LM=";
  };

  nativeBuildInputs = with pkgs; [ automake libtool autoconf texinfo ];

  buildInputs = with pkgs; [ ];

  configurePhase = ''
   ./configure --enable-static --disable-shared --with-curses
  '';

  installPhase = ''
    runHook preInstall
    make install DESTDIR=$out
    runHook postInstall
  '';
}
```
and noticed that now it contains readline.pc (with ncurses flag):
```
cat /nix/store/a44ax6aqi6fs89xa3vbdrz60qnkpyqdl-gnureadlinemy/usr/local/lib/pkgconfig/readline.pc
prefix=/usr/local
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
includedir=${prefix}/include

Name: Readline
Description: Gnu Readline library for command line editing
URL: http://tiswww.cwru.edu/php/chet/readline/rltop.html
Version: 8.2
Requires.private: ncurses
Libs: -L${libdir} -lreadline
Cflags: -I${includedir})
```
ok, and to be on safe side I have also did the same with ncurses (with --with-terms flag):
```
cat ncursesmy.nix
{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
, stdenv ? pkgs.stdenv
, fetchgit ? pkgs.fetchgit
}:

stdenv.mkDerivation rec {
  name = "ncursesmy";

  src = fetchgit {
    url = "https://github.com/mirror/ncurses.git";
    rev = "refs/tags/v6.4";
    sha256 = "sha256-Go3YvVaRzaL2t0AQ8UaEXxlW0U5J6c8eqprWP4z3S78=";
  };

  nativeBuildInputs = with pkgs; [ automake libtool autoconf texinfo ];

  buildInputs = with pkgs; [ ];

  configurePhase = ''
   ./configure --enable-static --disable-shared --with-terms
  '';

  installPhase = ''
    runHook preInstall
    make install DESTDIR=$out
    runHook postInstall
  '';
}
```
and specified all the paths via cmake parameters (final file):
```

{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
, lib ? pkgs.lib
, stdenv ? pkgs.stdenv
}:
let
  gnureadlinemy = (import ./gnureadlinemy.nix) {};
  ncursesmy = (import ./ncursesmy.nix) {};
  staticOptions = pkg: pkg.overrideAttrs(oldAttrs: {
    dontDisableStatic = true;
    enableSharedExecutables = false;
    configureFlags = (oldAttrs.configureFlags or []) ++ [ "--without-shared" "--disable-shared" "--disable-tests" ];
  });

  secp256k1my = (staticOptions pkgs.secp256k1);
  libsodiummy = (staticOptions pkgs.libsodium);

  microhttpdmy = pkgs.libmicrohttpd.overrideAttrs(oldAttrs: {
    dontDisableStatic = true;
    enableSharedExecutables = false;
    configureFlags = (oldAttrs.configureFlags or []) ++ [ "--enable-static" "--disable-tests" "--disable-benchmark" "--disable-shared" "--disable-https" "--with-pic" ];
  });


in
stdenv.mkDerivation {
  pname = "ton";
  version = "dev-bin";

  src = ./.;

  nativeBuildInputs = with pkgs;
    [  cmake ninja git pkg-config  ];

  buildInputs = with pkgs;
    [
      (openssl.override { static = true; }).dev
      microhttpdmy.dev
      (zlib.override { shared = false; }).dev
      secp256k1my
      libsodiummy.dev
      gnureadlinemy
      ncursesmy
      glibc.static
    ];

  cmakeFlags = [
    "-DTON_USE_ABSEIL=OFF"
    "-DBUILD_SHARED_LIBS=OFF"
    "-DREADLINE_FOUND=1"
    "-DREADLINE_INCLUDE_DIR=${gnureadlinemy}/usr/local/include"
    "-DREADLINE_LIBRARY=${gnureadlinemy}/usr/local/lib/libreadline.a"
    "-DNCURSES_FOUND=1"
    "-DNCURSES_INCLUDE_DIR=${ncursesmy}/usr/include"
    "-DNCURSES_LIBRARY=${ncursesmy}/usr/lib/libncurses.a"
  ];

  makeStatic = true;
  doCheck = false;

  LDFLAGS = [
     "-static-libgcc" "-static-libstdc++" "-static"
  ];
}
```
and the final linking command is "right" (containing ncurses and readline):

/nix/store/7wkshj58fcsl1f3zyi67qsxgl1p8nki1-gcc-wrapper-12.2.0/bin/g++ -march=native -fstrong-eval-order=some -fno-omit-frame-pointer -ffunction-sections -fdata-sections -Wall -Wextra -Wimplicit-fallthrough=2 -Wpointer-arith -Wcast-qual -Wsign-compare -Wduplicated-branches -Wduplicated-cond -Walloc-zero -Wlogical-op -Wno-tautological-compare -Wpointer-arith -Wvla -Wnon-virtual-dtor -Wno-unused-parameter -Wconversion -Wno-sign-conversion -Wno-redundant-move -O3 -DNDEBUG -static-libgcc -static-libstdc++ -static -Wl,--gc-sections -Wl,--exclude-libs,ALL lite-client/CMakeFiles/lite-client.dir/lite-client.cpp.o -o lite-client/lite-client  tdutils/libtdutils.a  tdactor/libtdactor.a  adnl/libadnllite.a  tl/libtl_api.a  tl/libtl_lite_api.a  tl-utils/libtl-lite-utils.a  crypto/libton_crypto.a  crypto/libton_block.a  terminal/libterminal.a  lite-client/liblite-client-common.a  libgit.a  **/nix/store/hqf4bd14zfxzrmqv5kmny3rwc2zzq9nm-ncursesmy/usr/lib/libncurses.a**  **/nix/store/7x7ppba6sdv5nw650d0jqlpvbcj8nm79-gnureadlinemy/usr/local/lib/libreadline.a**  adnl/libadnllite.a  tdnet/libtdnet.a  keys/libkeys.a  tl-utils/libtl-utils.a  tl-utils/libtl-lite-utils.a  tl/libtl_lite_api.a  crypto/libton_crypto.a  crypto/libton_block.a  crypto/libton_crypto.a  crypto/libton_block.a  crypto/libton_crypto_core.a  tddb/libtddb_utils.a  -lz  third-party/blst/libblst.a  /nix/store/lq3bdn2c0q0radxz1pdqyhp5iqhjvzn6-secp256k1-0.3.2/lib/libsecp256k1.a  /nix/store/anibb8mn9bwldxkdspcnjyjyy5l5y53v-libsodium-1.0.18/lib/libsodium.a  tdactor/libtdactor.a  tl/libtl_api.a  tdutils/libtdutils.a  /nix/store/7c9ib3kjd75cbyr1ql8xdjl9yp0j4vnw-openssl-3.0.8/lib/libcrypto.a  -ldl  /nix/store/jpqh4saqljf5b6yb6jf7xhizp9fm791c-zlib-1.2.13/lib/libz.a  third-party/crc32c/libcrc32c.a

but at the end still same missing reference to tputs..

Obviously I am missing the understanding how to let readline know about ncurses :/
```
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /nix/store/7x7ppba6sdv5nw650d0jqlpvbcj8nm79-gnureadlinemy/usr/local/lib/libreadline.a(complete.o): in function `rl_username_completion_function':
/build/readline/complete.c:2291: warning: Using 'getpwent' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /nix/store/7x7ppba6sdv5nw650d0jqlpvbcj8nm79-gnureadlinemy/usr/local/lib/libreadline.a(tilde.o): in function `tilde_expand_word':
/build/readline/./tilde.c:386: warning: Using 'getpwnam' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /nix/store/7x7ppba6sdv5nw650d0jqlpvbcj8nm79-gnureadlinemy/usr/local/lib/libreadline.a(shell.o): in function `sh_get_home_dir':
/build/readline/shell.c:168: warning: Using 'getpwuid' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /nix/store/7x7ppba6sdv5nw650d0jqlpvbcj8nm79-gnureadlinemy/usr/local/lib/libreadline.a(complete.o): in function `rl_username_completion_function':
/build/readline/complete.c:2286: warning: Using 'setpwent' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/readline/complete.c:2302: warning: Using 'endpwent' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: tdutils/libtdutils.a(IPAddress.cpp.o): in function `td::IPAddress::init_host_port(td::CSlice, td::CSlice, bool)':
IPAddress.cpp:(.text._ZN2td9IPAddress14init_host_portENS_6CSliceES1_b+0x30b): warning: Using 'getaddrinfo' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /nix/store/7c9ib3kjd75cbyr1ql8xdjl9yp0j4vnw-openssl-3.0.8/lib/libcrypto.a(libcrypto-lib-bio_sock.o): in function `BIO_gethostbyname':
(.text+0x71): warning: Using 'gethostbyname' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /nix/store/7x7ppba6sdv5nw650d0jqlpvbcj8nm79-gnureadlinemy/usr/local/lib/libreadline.a(display.o): in function `_rl_move_cursor_relative':
/build/readline/display.c:2842: undefined reference to `tputs'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /nix/store/7x7ppba6sdv5nw650d0jqlpvbcj8nm79-gnureadlinemy/usr/local/lib/libreadline.a(display.o): in function `_rl_move_vert':
/build/readline/display.c:2894: undefined reference to `tputs'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /nix/store/7x7ppba6sdv5nw650d0jqlpvbcj8nm79-gnureadlinemy/usr/local/lib/libreadline.a(display.o): in function `delete_chars':
/build/readline/display.c:3301: undefined reference to `tputs'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /nix/store/7x7ppba6sdv5nw650d0jqlpvbcj8nm79-gnureadlinemy/usr/local/lib/libreadline.a(display.o): in function `open_some_spaces':
/build/readline/display.c:3258: undefined reference to `tgoto'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/readline/display.c:3259: undefined reference to `tputs'
/nix/store/22p5nv7fbxhm06mfkwwnibv1nsz06x4b-binutils-2.40/bin/ld: /build/readline/display.c:3278: undefined reference to `tputs'

```
