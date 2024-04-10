From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Wed, 10 Apr 2024 16:50:52 +0000
Message-ID: <288624.c2048036106@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2048036106
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of passing `readlinemy` to buildInputs, does `readlinemy.dev` work?

In any case - if I was trying to build a static executable, I'd probably try something like this:
```
# export NIX_PATH=nixpkgs=https://github.com/nixOS/nixpkgs/archive/23.05.tar.gz

{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; } }:
let
  package =
  { cmake
  , git
  , libmicrohttpd
  , libsodium
  , ncurses
  , ninja
  , openssl
  , pkg-config
  , readline
  , secp256k1
  , stdenv
  , zlib
  }: stdenv.mkDerivation {
    pname = "prj";
    version = "dev-bin";

    src = ./.;

    nativeBuildInputs = [
      cmake
      ninja
      git
      pkg-config
    ];

    buildInputs = [
      libmicrohttpd
      libsodium
      ncurses
      openssl
      readline
      secp256k1
      zlib
    ];
  };
in
pkgs.pkgsStatic.callPackage package {}
```
This way, you could let `pkgsStatic` do the magic and not worry about all of that yourself.
