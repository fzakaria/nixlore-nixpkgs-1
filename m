From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Tue, 16 Apr 2024 18:57:29 +0000
Message-ID: <288624.c2059740836@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2059740836
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that if readline is taken from the nix repository (musl or glibc) after compilation it does not have any readline.pc 

You need to look into the `readline.dev` output. The readline.pc file is there, but it doesn't have `ncurses` in `Requires.private`. Not sure why, yet.

One thing I wonder: Are we actually talking about a "static only" problem here? I.e. does my simplified build setup in https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2048036106 work when you replace the final `pkgs.pkgsStatic.callPackage` call with `pkgs.callPackage`? Does that build a dynamically linked executable successfully?
