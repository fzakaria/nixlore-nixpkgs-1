From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] added s390x option type via magic attributes
Date: Tue, 16 Jul 2024 14:21:26 +0000
Message-ID: <327665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327665
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

added the binfmt magic attributes for s390x so the module option boot.binfmt.emulatedSystems's type would also include s390x-linux. While not part of supported platforms nix is aware of s390x and can cross/compile binaries for s390x or even minimal nixos sytem build.toplevel drv's <with some changes> judging by my efforts regarding bringing nixos to s390x. I think it would make sense to include this option since its a trivial change.

*S390X is the architecture used by IBM mainframes such as the IBM system Z10 in my case.*

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - (assuming this should work for other platforms as well due to the nature of the change)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

### usage/tested behavior:
if binfmt is  setup for s390x using the changes found in this commit. Running the code below (build for s390x) would have the following output:
```bash
$ cat 1.c
```
```C
#include<stdio.h>
int main(int argc, char ** argv) {
    printf("lol %i\n", argc);
    return 0;
 }
```
```bash
# s390x gcc compiler build for x86_64 but any arch should work 
/nix/store/hm6lyzbi70zyv6br3zp3s82pbbks26ak-s390x-unknown-linux-gnu-gcc-wrapper-13.3.0/bin/s390x-unknown-linux-gnu-gcc 1.c
$ ./a.out
lol 1
./a.out test
lol 2
```
if however binfmt isn't setup for the magic elf sequence added in this commit this would trigger a format error instead

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327665
base-commit: 7611ca53de91bf4027a5d588656c647910d88e82
