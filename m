From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Mon, 15 Apr 2024 06:15:17 +0000
Message-ID: <288624.c2055514869@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2055514869
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The readline.pc file contains no Requires.private or Libs.private mention for -lncurses,

Ah, but it contains `Requires.private: tinfo` - and `ncurses` provides `tinfo.pc`, too, which should include `-lncursesw`. So this should actually work with readline, I guess...
