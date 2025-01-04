From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ax25-apps
Date: Sat, 04 Jan 2025 17:04:07 +0000
Message-ID: <370906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370906
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build ax25-apps

## Build log

Build Log
```
gcc -DHAVE_CONFIG_H -I. -I..  -DAX25_SYSCONFDIR=\""/etc/ax25"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25"\"   -g -O2 -Wall -c -o routing.o routing.c
routing.c: In function 'route_add':
routing.c:83:13: error: implicit declaration of function 'malloc' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   83 |             malloc(sizeof(struct route_table_entry));
      |             ^~~~~~
routing.c:17:1: note: include '<stdlib.h>' or provide a declaration of 'malloc'
   16 | #include "ax25ipd.h"
  +++ |+#include <stdlib.h>
```
## Additional context

Might be another gcc 14 one

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7, NixOS, 25.05 (Warbler), 25.05beta732261.6df24922a140`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@sarcasticadmin

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370906
