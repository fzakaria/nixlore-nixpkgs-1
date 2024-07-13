From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libimobiledevice support for Windows
Date: Sat, 13 Jul 2024 17:52:21 +0000
Message-ID: <326700.c2227013410@nixpkgs.nixlore.dev>
In-Reply-To: <326700@nixpkgs.nixlore.dev>
References: <326700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326700#issuecomment-2227013410
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further update, even a mingw devshell possesses this library. I'm a little confused as to why the builder isn't capable of finding it, since this should be sourced directly from the stdenv.

EDIT: Is it because the builder is invoking `-lIphl` and not `-liphl`? I doubt the capitalization matters
```console
$ $CC -o main -liphlpapi main.c
$ file main.exe
main.exe: PE32+ executable (console) x86-64 (stripped to external PDB), for MS Windows, 10 sections
```
```nix
# shell.nix
{
  pkgs ? (import <nixpkgs> {}).pkgsCross.mingwW64
}:
pkgs.mkShell {}
```
```c
// main.c
#include <iphlpapi.h>

int main(void) {
	return 0;
}
```
