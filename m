From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bsdgames
Date: Sun, 29 Dec 2024 22:17:03 +0000
Message-ID: <369248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369248
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. Install bsdgames via whichever mechanism.

Looks like more gcc 14 fallout.

## Build log

```
error: builder for '/nix/store/mnykjlmw8wmdxrgksck247crhxp13l6f-bsd-games-2.17.drv' failed with exit code 2;
       last 25 log lines:
       > hunt/hunt/otto.c:179:9: warning: 'sigblock' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
       >   179 |         old_mask = sigblock(sigmask(SIGALRM));
       >       |         ^~~~~~~~
       > In file included from include/signal.h:40,
       >                  from hunt/hunt/otto.c:54:
       > /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/signal.h:173:12: note: declared here
       >   173 | extern int sigblock (int __mask) __THROW __attribute_deprecated__;
       >       |            ^~~~~~~~
       > hunt/hunt/otto.c:179:20: warning: sigmask is deprecated
       >   179 |         old_mask = sigblock(sigmask(SIGALRM));
       >       |                    ^~~~~~~~~~~~~~~~~~~~~~~
       > hunt/hunt/otto.c:181:9: error: implicit declaration of function 'sigpause'; did you mean 'pause'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >   181 |         sigpause(old_mask);
       >       |         ^~~~~~~~
       >       |         pause
       > hunt/hunt/otto.c:182:9: warning: 'sigsetmask' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
       >   182 |         sigsetmask(old_mask);
       >       |         ^~~~~~~~~~
       > /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/signal.h:176:12: note: declared here
       >   176 | extern int sigsetmask (int __mask) __THROW __attribute_deprecated__;
       >       |            ^~~~~~~~~~
       > hunt/hunt/otto.c:225:16: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
       >   225 |         (void) write(Socket, command, comlen);
       >       |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make: *** [GNUmakefile:466: hunt/hunt/otto.o] Error 1
       For full logs, run 'nix log /nix/store/mnykjlmw8wmdxrgksck247crhxp13l6f-bsd-games-2.17.drv'.
```

Full build failure log at https://gist.github.com/nipsy/091b29eb8e128de645ad81443d720920.

## Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```

## Notify maintainers

@viric 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369248
