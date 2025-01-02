From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `arj`
Date: Thu, 02 Jan 2025 11:18:12 +0000
Message-ID: <370191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370191
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *arj*

## Build log

Build Log
```
error: builder for '/nix/store/x2ffcp8db6dbp6hy41pvyzsrh8hkiszl-arj-3.10.22.drv' failed with exit code 2;
       last 25 log lines:
       > gcc -DSFL=4 -c -Ilinux-gnu -I./linux-gnu/en/rs -I. -DLOCALE=LANG_en -DLOCALE_DESC="\"en\"" -DPKGLIBDIR="\"/nix/store/0dd0r8ig8invvy0j89nf8h68mwir97yg-arj-3.10.22/lib/arj\"" -D_UNIX  -g -O2  -olinux-gnu/en/rs/arj/file_reg.o file_reg.c
       > gcc -DSFL=4 -c -Ilinux-gnu -I./linux-gnu/en/rs -I. -DLOCALE=LANG_en -DLOCALE_DESC="\"en\"" -DPKGLIBDIR="\"/nix/store/0dd0r8ig8invvy0j89nf8h68mwir97yg-arj-3.10.22/lib/arj\"" -D_UNIX  -g -O2  -olinux-gnu/en/rs/arj/decode.o decode.c
       > gcc -DSFL=4 -c -Ilinux-gnu -I./linux-gnu/en/rs -I. -DLOCALE=LANG_en -DLOCALE_DESC="\"en\"" -DPKGLIBDIR="\"/nix/store/0dd0r8ig8invvy0j89nf8h68mwir97yg-arj-3.10.22/lib/arj\"" -D_UNIX  -g -O2  -olinux-gnu/en/rs/arj/encode.o encode.c
       > gcc -DSFL=4 -c -Ilinux-gnu -I./linux-gnu/en/rs -I. -DLOCALE=LANG_en -DLOCALE_DESC="\"en\"" -DPKGLIBDIR="\"/nix/store/0dd0r8ig8invvy0j89nf8h68mwir97yg-arj-3.10.22/lib/arj\"" -D_UNIX  -g -O2  -olinux-gnu/en/rs/arj/arj.o arj.c
       > arj.c: In function 'final_cleanup':
       > arj.c:594:3: error: implicit declaration of function 'fcloseall'; did you mean 'fclose'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   594 |   fcloseall();
       >       |   ^~~~~~~~~
       >       |   fclose
       > In file included from arj.h:13,
       >                  from arj.c:13:
       > arj.c: In function 'exec_cmd':
       > environ.h:936:26: warning: ignoring return value of 'system' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
       >   936 |  #define system_cmd(cmd) system(cmd)
       >       |                          ^~~~~~~~~~~
       > arj.c:559:2: note: in expansion of macro 'system_cmd'
       >   559 |  system_cmd(cmd);
       >       |  ^~~~~~~~~~
       > arj.c: In function 'final_cleanup':
       > arj.c:641:3: warning: ignoring return value of 'freopen' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
       >   641 |   freopen(dev_con, m_w, stdout);
       >       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[1]: *** [GNUmakefile:150: linux-gnu/en/rs/arj/arj.o] Error 1
       > make[1]: Leaving directory '/build/arj-3.10.22'
       > make: *** [GNUmakefile:194: all] Error 2
       For full logs, run 'nix log /nix/store/x2ffcp8db6dbp6hy41pvyzsrh8hkiszl-arj-3.10.22.drv'.
error: 1 dependencies of derivation '/nix/store/c74qpykj7n2sy51llvhhhfbjw01rsn7w-arj-3.10.22_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0r45whhhyvfgd2i26w30saqgjc0r5dxj-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f14nb60f3z333q0qn529nyvr2lkwwi1s-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sms6h2ffbxmf7dsvplya2brd7vdqbm1l-nixos-system-nixos-25.05.20241229.88195a9.drv' failed to build
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 25.05 (Warbler), 25.05beta729683.88195a94f390`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-25.05beta729683.88195a94f390"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@svanderburg

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370191
