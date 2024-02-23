From: "neodix42" <neodix42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Fri, 23 Feb 2024 10:22:21 +0000
Message-ID: <288624.c1961069238@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-1961069238
X-GitHub-Login: neodix42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I just tried your recommendation. Took that 8.2.nix file from your link (removed windows and meta parts) and it is the same - it compiles without specifying static option, but once I want to compile it statically it returns the same errors. Below is my version of the modified 8.2.nix file. Maybe I am setting that **configurePhase** wrongly...
```
{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
, stdenv ? pkgs.stdenv
, lib ? pkgs.lib
, fetchgit ? pkgs.fetchgit
, fetchurl ? pkgs.fetchurl
, fetchpatch ? pkgs.fetchpatch
, ncurses ? pkgs.ncurses
, termcap ? pkgs.termcap
, curses-library ?
    if stdenv.hostPlatform.isWindows
    then termcap
    else ncurses
}:

stdenv.mkDerivation rec {
  pname = "readline";
  version = "8.2p${toString (builtins.length upstreamPatches)}";

  src = fetchgit {
    url = "https://git.savannah.gnu.org/git/readline.git";
    rev = "refs/tags/readline-8.2";
    sha256 = "sha256-AT0WVrqbenjCFFo2mS/om3Y5jIRSJe4V8IEOyw324LM=";
  };

#  src = fetchurl {
#    url = "mirror://gnu/readline/readline-${meta.branch}.tar.gz";
#    sha256 = "sha256-P+txcfFqhO6CyhijbXub4QmlLAT0kqBTMx19EJUAfDU=";
#  };

  configurePhase = ''
   ./configure --enable-static
  '';

  outputs = [ "out" "dev" "man" "doc" "info" ];
  strictDeps = true;
  propagatedBuildInputs = [ curses-library ];

  patchFlags = [ "-p0" ];

  upstreamPatches =
    (let
       patch = nr: sha256:
         fetchurl {
           url = "mirror://gnu/readline/readline-8.2-patches/readline82-${nr}";
           inherit sha256;
         };
     in
       import ./readline-8.2-patches.nix patch);

  patches = lib.optionals (curses-library.pname == "ncurses") [
    ./link-against-ncurses.patch
  ] ++ [
    ./no-arch_only-8.2.patch
  ]
  ++ upstreamPatches;
}
```
