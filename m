From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcode-intel: enable building on platforms other than x86_64-linux
Date: Thu, 13 Feb 2025 17:35:47 +0000
Message-ID: <380722.c2657306215@nixpkgs.nixlore.dev>
In-Reply-To: <380722@nixpkgs.nixlore.dev>
References: <380722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380722#issuecomment-2657306215
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not adding other platforms to iucode_tool?

iucode-tool uses stuff from cpuid.h at runtime, which is only available for x86-compatible platforms AFAIK.

This is the error I get when attempting to build iucode-tool for aarch64-linux host platform (after uncommenting the `meta.platforms` for the derivation):
```
       > aarch64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I.     -O3 -g -Wall -Wextra -Wformat=2 -Werror=format-security -Wformat-signedness -Wformat-overflow=2 -Wformat-truncation=2 -Wtrampolines -Wcast-align -Wsign-conversion -Wnull-dereference -Wstrict-prototypes -Wmissing-prototypes -Wmissing-declarations -Wredundant-decls -Wstrict-overflow -Winit-self -Wshadow -Wrestrict -Wpointer-arith -Wlogical-op -Wbad-function-cast -Wwrite-strings -Wduplicated-branches -Wduplicated-cond -Walloca -Wvla -Walloc-zero -Walloc-size-larger-than=1073741824 -fstack-protector-strong -Wstack-protector -fPIE -c -o iucode_tool.o iucode_tool.c
       > iucode_tool.c:34:10: fatal error: cpuid.h: No such file or directory
       >    34 | #include <cpuid.h>
       >       |          ^~~~~~~~~
       > compilation terminated.
       > make[1]: *** [Makefile:453: iucode_tool.o] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:332: all] Error 2
```
