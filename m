From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lha
Date: Thu, 02 Jan 2025 20:14:04 +0000
Message-ID: <370358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370358
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `NIXPKGS_ALLOW_UNFREE=1 nix build github:NixOS/nixpkgs/88195a94#lha --impure`

## Build log

Build Log
```
note: keeping build directory '/var/tmp/nix-build-lha-unstable-2021-01-07.drv-2'
error: builder for '/nix/store/31k2qff923l8z012i6ysz7lji7sy4ldx-lha-unstable-2021-01-07.drv' failed with exit code 2;
       last 25 log lines:
>       |                    long long int   uint64_t {aka long unsigned int}
>       |                 %ld
> header.c:213:29: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 3 has type 'uint64_t' {aka 'long unsigned int'} [-Wformat=]
>   213 |         printf("%lld(%#016llx)\n", l, l);
>       |                      ~~~~~~~^         ~
>       |                             |         |
>       |                             |         uint64_t {aka long unsigned int}
>       |                             long long unsigned int
>       |                      %#016lx
> header.c: In function 'get_bytes':
> header.c:241:20: warning: format '%d' expects argument of type 'int', but argument 2 has type 'long int' [-Wformat=]
>   241 |         printf("%02d %2d: \"", get_ptr - start_ptr, len);
>       |                 ~~~^           ~~~~~~~~~~~~~~~~~~~
>       |                    |                   |
>       |                    int                 long int
>       |                 %02ld
> header.c: In function 'init_header':
> header.c:1568:9: warning: ignoring return value of 'readlink' declared with attribute 'warn_unused_result' [-Wunused-result]
>  1568 |         readlink(name, hdr->realname, sizeof(hdr->realname));
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> make[2]: *** [Makefile:424: header.o] Error 1
> make[2]: Leaving directory '/build/source/src'
> make[1]: *** [Makefile:373: all-recursive] Error 1
> make[1]: Leaving directory '/build/source'
> make: *** [Makefile:314: all] Error 2
       For full logs, run 'nix log /nix/store/31k2qff923l8z012i6ysz7lji7sy4ldx-lha-unstable-2021-01-07.drv'.
```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11-xanmod1, NixOS, 25.05 (Warbler), 25.05.20241213.3566ab7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/frontear/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/frontear/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/frontear/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/frontear/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/smghprxmwyp707kqljlm4fsxm7h5wd72-lix-2.91.1/share`
 - nixpkgs: `/nix/store/haa4yg8jy1pv2qdpai4ps0phyg7qpsnz-input-farm/nixpkgs
```
## Notify maintainers

@svanderburg

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370358
