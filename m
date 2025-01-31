From: "dko1905" <dko1905@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-xtensa-lx106-embedded-8: init
Date: Fri, 31 Jan 2025 12:33:15 +0000
Message-ID: <375185.c2627154544@nixpkgs.nixlore.dev>
In-Reply-To: <375185@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185#issuecomment-2627154544
X-GitHub-Login: dko1905
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm grateful that you have gone over and beyond with helping in this PR.

But I'm not sure what requirements you have. The Debian package, although cool, is very complex and over my head, and I would not be able to port it to nix by myself.
(look at `debian/rules` & `debian/control` in https://salsa.debian.org/electronics-team/toolchains/gcc-xtensa)

As for your amazing work getting `autoPatchelfHook` working, only `xtensa-lx106-elf-gdb` depends on `libpython2.7.so.1.0`.
We might as well call it deprecated and remove it from the nixpkg. From my limited testing in a `debian:sid` container, it seems like Debian removed it too.
```sh
$ # Currently running in debian:sid docker container
$ apt update && apt install gcc-xtensa-lx106
$ xtensa-lx106-elf-gcc --version
xtensa-lx106-elf-gcc (13.2.0-6+14+b1) 13.2.0
Copyright (C) 2023 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

$ xtensa-lx106-elf-gdb --version
bash: xtensa-lx106-elf-gdb: command not found
```

My personal opinion is:
1. the binary gcc version 8 release from espressif should be ported first (with gdb if possible, without if not)
2. compiled from source gcc version 13 as in Debian could be ported afterwords
