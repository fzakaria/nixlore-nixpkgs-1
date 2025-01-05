From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: fix cross compiling
Date: Sun, 05 Jan 2025 12:45:54 +0000
Message-ID: <370992.r2530890076@nixpkgs.nixlore.dev>
In-Reply-To: <370992@nixpkgs.nixlore.dev>
References: <370992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370992#pullrequestreview-2530890076
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this doesn't seem to work for me. it breaks clang and it doesn't seem do what it set out to do, which is build for riscv64. it just uses the build system compiler to build the package and produce binaries for the build system, it seems.

```
$ nix-build -A pkgsCross.riscv64.lua-language-server
$ file result/share/lua-language-server/bin/lua-language-server                                                                    
result/share/lua-language-server/bin/lua-language-server: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, stripped
```
