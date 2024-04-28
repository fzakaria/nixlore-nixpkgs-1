From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.4 -> 6.5
Date: Sun, 28 Apr 2024 20:37:17 +0000
Message-ID: <307484.c2081646581@nixpkgs.nixlore.dev>
In-Reply-To: <307484@nixpkgs.nixlore.dev>
References: <307484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307484#issuecomment-2081646581
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `aalib` fails to build now:

```
       > aacurses.c: In function 'curses_getsize':
       > aacurses.c:74:20: error: invalid use of incomplete typedef 'WINDOW' {aka 'struct _win_st'}
       >    74 |     *width = stdscr->_maxx + 1;
       >       |                    ^~
```

Will need it fixed first and build a few more direct reverse dependencies. Known breakages so far:
- [x] `aalib`: https://sourceforge.net/p/aa-project/patches/10/
- [ ] `libviper`: https://github.com/TragicWarrior/libviper/issues/17
- [x] `libgnt`: fixed upstream in `3.14.4-dev`
