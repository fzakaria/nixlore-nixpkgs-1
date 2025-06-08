From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsraft: 0.30 -> 0.31; newsraft: refactor
Date: Sun, 08 Jun 2025 15:55:37 +0000
Message-ID: <415045.c2954149973@nixpkgs.nixlore.dev>
In-Reply-To: <415045@nixpkgs.nixlore.dev>
References: <415045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415045#issuecomment-2954149973
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415045`
Commit: `668d78df00fa6aa8d0af2acbc312dde077211f2e`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- newsraft

---

Error logs: `x86_64-darwin`

newsraft
<pre>Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/bash PREFIX=\$\(out\)
cc -std=c99 -O3 `pkg-config --cflags libcurl  2>/dev/null` `pkg-config --cflags expat    2>/dev/null` `pkg-config --cflags gumbo    2>/dev/null` `pkg-config --cflags sqlite3  2>/dev/null` -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_XOPEN_SOURCE=700 -Isrc  -o newsraft src/newsraft.c `pkg-config --libs   libcurl  2>/dev/null || echo '-lcurl'` `pkg-config --libs   expat    2>/dev/null || echo '-lexpat'` `pkg-config --libs   gumbo    2>/dev/null || echo '-lgumbo'` `pkg-config --libs   sqlite3  2>/dev/null || echo '-lsqlite3'` -lpthread
In file included from src/newsraft.c:9:
In file included from src/curses.c:3:
src/termbox2.h:2146:5: error: call to undeclared function 'cfmakeraw'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 2146 |     cfmakeraw(&tios);
      |     ^
src/termbox2.h:2300:19: error: use of undeclared identifier 'SIGWINCH'
 2300 |     if (sigaction(SIGWINCH, &sa, NULL) != 0) {
      |                   ^
src/termbox2.h:2434:15: error: use of undeclared identifier 'SIGWINCH'
 2434 |     sigaction(SIGWINCH, &sa, NULL);
      |               ^
3 errors generated.
make: *** [makefile:56: newsraft] Error 1</pre>
