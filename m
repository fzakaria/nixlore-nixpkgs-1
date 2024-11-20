From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use native Clang as a cross-compiler
Date: Wed, 20 Nov 2024 19:23:46 +0000
Message-ID: <357633.c2489376028@nixpkgs.nixlore.dev>
In-Reply-To: <357633@nixpkgs.nixlore.dev>
References: <357633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357633#issuecomment-2489376028
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ nix-build . -A pkgsCross.x86_64-darwin.hello
$ file result/bin/hello
result/bin/hello: Mach-O 64-bit executable x86_64
$ nix-build . -A pkgsCross.gnu64.pkgsLLVM.hello
$ file result/bin/hello
result/bin/hello: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/rryx5a992vbllnrh1xysmbr8wln9p6yr-glibc-x86_64-unknown-linux-gnu-2.40-36/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
$ nix-build . -A pkgsCross.gnu64.pkgsLLVM.hello-cpp
$ nix-store -qR ./result
/nix/store/szgiwhnvzyvlij5vch3wviwqq2jv74a7-libgcc-x86_64-unknown-linux-gnu-14-20241116
/nix/store/rryx5a992vbllnrh1xysmbr8wln9p6yr-glibc-x86_64-unknown-linux-gnu-2.40-36
/nix/store/wmmxfvvlqahn9sdawd400q4nz2sywqs9-libunwind-x86_64-unknown-linux-gnu-19.1.3
/nix/store/rgn3gk4rsjrwwid1jkwcnz1lhcc6jqsk-libcxx-x86_64-unknown-linux-gnu-19.1.3
/nix/store/3xk84b5qjnp9lnyi3lgywp5bsw73jjkw-hello-cpp-x86_64-unknown-linux-gnu
```
