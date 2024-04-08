From: "neodix42" <neodix42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Mon, 08 Apr 2024 16:51:53 +0000
Message-ID: <288624.c2043226643@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2043226643
X-GitHub-Login: neodix42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right guys. I found a bug in our FindReadline.cmake file. 
However, still after adding `pkgsStatic.readline.dev` I receive an error:

`/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: (.text+0x45d9): undefined reference to 'tputs'`

seems to be a common problem, but after adding `pkgsStatic.ncurses.dev` the same error appears.
I have also tried to add linking flag -lncurses (didn't help) even though have paths to static libreadline.a. Btw, I am using `makeStatic = true;` in my nix file, maybe that causes a problem..

Is there any special handling of libreadline with combination of ncurses? Any advice is welcomed, otherwise you can close the topic. Thank you.
