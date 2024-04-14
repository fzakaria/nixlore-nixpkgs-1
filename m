From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Sun, 14 Apr 2024 19:33:16 +0000
Message-ID: <288624.c2054163146@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2054163146
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest you try to use `libedit` instead of `readline`. It's a drop-in replacement, but with a significant difference for static linking:

The `readline.pc` file contains no `Requires.private` or `Libs.private` mention for `-lncurses`, but `libedit.pc` does have `Libs.private: -lncurses` in it. So this should work.
