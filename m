From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.pkgsCross.i686-embedded.buildPackages.binutils: fails to build
Date: Fri, 09 May 2025 21:55:49 +0000
Message-ID: <404741.c2867951241@nixpkgs.nixlore.dev>
In-Reply-To: <404741@nixpkgs.nixlore.dev>
References: <404741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404741#issuecomment-2867951241
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's the `newlib` build failure as a dependency, not `binutils`:

```
$ nix build --no-link -f. pkgsCross.i686-embedded.stdenv.cc.libc -L
...
newlib-i686-elf> ../.././libgloss/i386/cygmon-gmon.c: In function 'monstartup':
newlib-i686-elf> ../.././libgloss/i386/cygmon-gmon.c:109:21: error: implicit declaration of function 'sbrk' [-Wimplicit-function-declaration]
newlib-i686-elf>   109 |   buffer = (char *) sbrk (monsize);
newlib-i686-elf>       |                     ^~~~
newlib-i686-elf> ../.././libgloss/i386/cygmon-gmon.c:112:7: error: implicit declaration of function 'write'; did you mean 'fwrite'? [-Wimplicit-function-declaration]
newlib-i686-elf>   112 |       write (2, MSG , sizeof(MSG));
newlib-i686-elf>       |       ^~~~~
newlib-i686-elf>       |       fwrite
newlib-i686-elf> ../.././libgloss/i386/cygmon-gmon.c:113:7: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
newlib-i686-elf>   113 |       return;
newlib-i686-elf>       |       ^~~~~~
...
```
