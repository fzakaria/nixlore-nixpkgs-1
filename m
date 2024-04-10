From: "neodix42" <neodix42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Wed, 10 Apr 2024 08:49:31 +0000
Message-ID: <288624.c2046936316@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2046936316
X-GitHub-Login: neodix42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have tried to get rid of musl static libraries, but still got the same `undefined reference to 'tputs'`, the final script looks like:
```
# export NIX_PATH=nixpkgs=https://github.com/nixOS/nixpkgs/archive/23.05.tar.gz

{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
, lib ? pkgs.lib
, stdenv ? pkgs.stdenv
}:
let

  staticOptions = pkg: pkg.overrideAttrs(oldAttrs: {
    dontDisableStatic = true;
    enableSharedExecutables = false;
    configureFlags = (oldAttrs.configureFlags or []) ++ [ "--without-shared" "--disable-shared" "--disable-tests" ];
  });

  secp256k1my = (staticOptions pkgs.secp256k1);
  libsodiummy = (staticOptions pkgs.libsodium);
  readlinemy = (staticOptions pkgs.readline);
  ncursesmy = (staticOptions pkgs.ncurses);
  microhttpdmy = (staticOptions pkgs.libmicrohttpd);

in
stdenv.mkDerivation {
  pname = "prj";
  version = "dev-bin";

  src = ./.;

  nativeBuildInputs = with pkgs;
    [  cmake ninja git pkg-config  ];

  buildInputs = with pkgs;
    [
      (openssl.override { static = true; }).dev
      microhttpdmy
      (zlib.override { shared = false; }).dev
      secp256k1my
      libsodiummy
      readlinemy
      ncursesmy
      glibc.static
    ];

  makeStatic = true;

  LDFLAGS = [
     "-static-libgcc" "-static-libstdc++" "-static"
  ];
}
```
and the part of output:
```
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(display.o): in function `update_line':
(.text+0x406b): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0x4135): undefined reference to `tgoto'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0x4149): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0x4305): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0x495f): undefined reference to `tgoto'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0x4971): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0x4b35): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0x4b97): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(display.o): in function `_rl_clear_screen':
(.text+0x70df): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(display.o): in function `_rl_clear_to_eol':
(.text+0x2176): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(display.o):(.text+0x7104): more undefined references to `tputs' follow
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o): in function `_rl_get_screen_size':
(.text+0x163): undefined reference to `tgetnum'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0x1a2): undefined reference to `tgetnum'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o): in function `_rl_backspace':
(.text+0x680): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o): in function `rl_ding':
(.text+0x74a): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o): in function `_rl_init_terminal_io':
(.text+0xb92): undefined reference to `PC'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xbad): undefined reference to `BC'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xbba): undefined reference to `UP'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xc49): undefined reference to `tgetent'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xc87): undefined reference to `tgetstr'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xcb4): undefined reference to `PC'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xccc): undefined reference to `BC'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xce0): undefined reference to `UP'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xcf5): undefined reference to `tgetflag'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xd57): undefined reference to `tgetflag'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0xf29): undefined reference to `tgetflag'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o): in function `_rl_enable_meta_key':
(.text+0x10c7): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o): in function `_rl_disable_meta_key':
(.text+0x1129): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o): in function `_rl_cr':
(.text+0x707): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o): in function `_rl_standout_on':
(.text+0x7b3): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o): in function `_rl_standout_off':
(.text+0x7f3): undefined reference to `tputs'
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: /nix/store/8gfj3jnf74kqdl5djm7in8rygyjhg20x-readline-8.2p10/lib/libreadline.a(terminal.o):(.text+0x1049): more undefined references to `tputs' follow
collect2: error: ld returned 1 exit status
```
is this a bug or still a misuse?
