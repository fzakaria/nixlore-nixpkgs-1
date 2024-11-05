From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cemu: 2.0-92 -> 2.2
Date: Tue, 05 Nov 2024 09:44:37 +0000
Message-ID: <350100.c2456700089@nixpkgs.nixlore.dev>
In-Reply-To: <350100@nixpkgs.nixlore.dev>
References: <350100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350100#issuecomment-2456700089
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed at current master, caused by `glslang` version bump https://github.com/NixOS/nixpkgs/commit/d0b808a4a33e01d005db50629db611729d3cef59

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
Command: `nixpkgs-review pr 350100`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cemu
```
building '/nix/store/b8npkwv2qpy35rd0jlja6l73rcx9xjvs-cemu-2.2.drv'...
error: builder for '/nix/store/b8npkwv2qpy35rd0jlja6l73rcx9xjvs-cemu-2.2.drv' failed with exit code 1;
       last 10 log lines:
       >     inlined from '_FUN' at /build/source/src/Cafe/OS/libs/nn_boss/nn_boss.cpp:1613:0:
       > /nix/store/932dj5qwfzck90mnvqpd1f9hjqznaqdj-glibc-2.40-36-dev/include/bits/string_fortified.h:59:33: warning: '__builtin_memset' writing 40 bytes into a region of size 0 overflows the destination [-Wstringop-overflow=]
       >    59 |   return __builtin___memset_chk (__dest, __ch, __len,
       >       |                                 ^
       > In function '_FUN':
       > lto1: note: destination object is likely at address zero
       > /nix/store/pbixrqd120nnw8a0ygfpm3mnwlr1mbj7-binutils-2.43.1/bin/ld: /build/ccw7VvZr.ltrans71.ltrans.o: undefined reference to symbol '_ZN7glslang7TShader10setStringsEPKPKci'
       > /nix/store/pbixrqd120nnw8a0ygfpm3mnwlr1mbj7-binutils-2.43.1/bin/ld: /nix/store/09465jfdjm4lkddh5w1ih6q95vbmpmjh-glslang-15.0.0/lib/libglslang.so.15: error adding symbols: DSO missing from command line
       > collect2: error: ld returned 1 exit status
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/b8npkwv2qpy35rd0jlja6l73rcx9xjvs-cemu-2.2.drv'.
```
Overriding `glslang` to 14.3 make cemu build again, see https://github.com/azuwis/nixpkgs/tree/push-szqvlxryoopy
