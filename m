From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dd_rescue
Date: Thu, 26 Dec 2024 09:45:18 +0000
Message-ID: <368282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368282
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build dd_rescue using master branch

## Build log

Build Log
```
<...>
dd_rescue> checking if gcc supports -msse4.2... yes
dd_rescue> checking if gcc supports -mavx2... yes
dd_rescue> checking if gcc supports -mrdrnd... yes
dd_rescue> checking if gcc supports -maes... yes
dd_rescue> checking whether asm rep nop is supported... yes
dd_rescue> configure: creating ./config.status
dd_rescue> config.status: creating config.h
dd_rescue> test -e test_crypt.sh || ln -s ./test_crypt.sh .
dd_rescue> test -e test_lzo_fuzz.sh || ln -s ./test_lzo_fuzz.sh .
dd_rescue> test -e calchmac.py || ln -s ./calchmac.py .
dd_rescue> #gcc -Os -Wall -g -D_FORTIFY_SOURCE=2  -DHAVE_CONFIG_H -I . -DHAVE_AESNI -DGEN_DEP -msse4.2 -maes -mavx2 -mrdrnd -MM ./*.c >.dep
dd_rescue> gcc -Os -Wall -g -D_FORTIFY_SOURCE=2  -DHAVE_CONFIG_H -I . -DHAVE_AESNI -DGEN_DEP -D__AES__ -D__SSE4_1__ -D__SSSE3__ -D__SSE3__ -D__SSE2__ -D__SSE__ -D__MMX__ -I . -MM ./*.c >.dep
dd_rescue> sed 's/\.o:/\.po:/' <.dep >.dep2
dd_rescue> cat .dep2 >> .dep
dd_rescue> rm .dep2
dd_rescue> /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash: line 1: git: command not found
dd_rescue> gcc -Os -Wall -g -D_FORTIFY_SOURCE=2  -DHAVE_CONFIG_H -I . -DHAVE_AESNI -DVERSION=\"1.99.8\"  -D__COMPILER__="\"gcc (GCC) 14.2.1 20241116\"" -DID=\"DD_RESCUE_1_99_8\"  -fPIE -c random.c
dd_rescue> random.c: In function 'random_bytes':
dd_rescue> random.c:69:37: error: implicit declaration of function 'getrandom'; did you mean 'srandom'? [-Wimplicit-function-declaration]
dd_rescue>    69 | #define READ_RAND(fd, buf, ln, flg) getrandom(buf, ln, flg)
dd_rescue>       |                                     ^~~~~~~~~
dd_rescue> random.c:102:27: note: in expansion of macro 'READ_RAND'
dd_rescue>   102 |                 int err = READ_RAND(fd, &rnd, 4, flg);
dd_rescue>       |                           ^~~~~~~~~
dd_rescue> make: *** [Makefile:226: random.o] Error 1
```
## Additional context

## Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 25.05 (Warbler), 25.05.20241221.a168813`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20241101_2e5759e3`
 - nixpkgs: `/nix/store/rfidw50bwmp9by3zlc17jgfwv2zp4896-source`
```
my nixpkgs is slightly modified but only in minor ways that should be unrelated to this. i have recently merged 9a90c6b6218860ab29f79ecd6213c3a547c15c7e and before that was successfully on 3f0036916daca9836ba2c3f236b0ae051949a0a8 and have made no modifications since.

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368282
