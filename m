From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] connman: apply patches for CVE-2025-32366 and CVE-2025-32743
Date: Sun, 01 Jun 2025 08:26:52 +0000
Message-ID: <411490.c2926806832@nixpkgs.nixlore.dev>
In-Reply-To: <411490@nixpkgs.nixlore.dev>
References: <411490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411490#issuecomment-2926806832
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411490`
Commit: `e558c6d510fa92a4fcfe7061a73980aa30ad3180`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- connman-ncurses

  :white_check_mark: 6 packages built:

- CuboCore.coretoppings
- connman
- connman-gtk
- connmanFull
- connmanMinimal
- connman_dmenu

---
### `aarch64-linux`

  :x: 1 package failed to build:

- connman-ncurses

  :white_check_mark: 6 packages built:

- CuboCore.coretoppings
- connman
- connman-gtk
- connmanFull
- connmanMinimal
- connman_dmenu

---

Error logs: `x86_64-linux`

connman-ncurses
<pre>  CC       ncurses_utils.o
ncurses_utils.c: In function 'print_in_footer':
ncurses_utils.c:46:9: warning: 'vwprintw' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   46 |         vwprintw(win_footer, msg, args);
      |         ^~~~~~~~
In file included from /nix/store/myw381bc9yqd709hpray9lp7l98qmlm1-ncurses-6.5-dev/include/form.h:40,
                 from ncurses_utils.c:30:
/nix/store/myw381bc9yqd709hpray9lp7l98qmlm1-ncurses-6.5-dev/include/curses.h:833:28: note: declared here
  833 | extern NCURSES_EXPORT(int) vwprintw (WINDOW *, const char *, va_list) GCC_DEPRECATED(use vw_printw)     /* implemented */
      |                            ^~~~~~~~
  CC       renderers.o
renderers.c: In function '__renderers_free_home_page':
renderers.c:291:44: error: invalid use of incomplete typedef 'ITEM' {aka 'struct tagITEM'}
  291 |                 free((void *) main_items[i]->description.str);
      |                                            ^~
renderers.c:292:44: error: invalid use of incomplete typedef 'ITEM' {aka 'struct tagITEM'}
  292 |                 free((void *) main_items[i]->name.str);
      |                                            ^~
make[1]: *** [Makefile:413: renderers.o] Error 1
make: *** [Makefile:320: all] Error 2</pre>

---

Error logs: `aarch64-linux`

connman-ncurses
<pre>  CC       ncurses_utils.o
ncurses_utils.c: In function 'print_in_footer':
ncurses_utils.c:46:9: warning: 'vwprintw' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   46 |         vwprintw(win_footer, msg, args);
      |         ^~~~~~~~
In file included from /nix/store/32bdcxxc57h6gvvb22vv14xca328gxbc-ncurses-6.5-dev/include/form.h:40,
                 from ncurses_utils.c:30:
/nix/store/32bdcxxc57h6gvvb22vv14xca328gxbc-ncurses-6.5-dev/include/curses.h:833:28: note: declared here
  833 | extern NCURSES_EXPORT(int) vwprintw (WINDOW *, const char *, va_list) GCC_DEPRECATED(use vw_printw)     /* implemented */
      |                            ^~~~~~~~
  CC       renderers.o
renderers.c: In function '__renderers_free_home_page':
renderers.c:291:44: error: invalid use of incomplete typedef 'ITEM' {aka 'struct tagITEM'}
  291 |                 free((void *) main_items[i]->description.str);
      |                                            ^~
renderers.c:292:44: error: invalid use of incomplete typedef 'ITEM' {aka 'struct tagITEM'}
  292 |                 free((void *) main_items[i]->name.str);
      |                                            ^~
make[1]: *** [Makefile:413: renderers.o] Error 1
make: *** [Makefile:320: all] Error 2</pre>

---

build failure not a regression.
