From: "NateWright" <NateWright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Fri, 30 May 2025 02:45:41 +0000
Message-ID: <400938.c2921080417@nixpkgs.nixlore.dev>
In-Reply-To: <400938@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#issuecomment-2921080417
X-GitHub-Login: NateWright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it confirmed to work with linux 6.15? I am using cachyos 6.15 and I am getting a build failure.
```
error: 1 dependencies of derivation '/nix/store/sm3jinf8b8z833xmcmhjakarl7p575vv-linux-6.15.0-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ni8igvs9z8y4c6m7hy9y100bpxq2gf9q-nixos-system-nwright-nixos-pc-24.11.20250528.78add7b.drv' failed to build
┏━ 1 Errors:
┃ error: builder for '/nix/store/dkxxlhvva2r8836rkggw5ndiym9adq1l-xone-0.3-unstable-2024-12-23.drv' failed with exit code 2;
┃        last 25 log lines:
┃        >   645 |         __underlying_##op(p, q, __copy_size);                           \
┃        >       |         ^~~~~~~~~~~~~
┃        > /nix/store/6lcz8r0ygva68y2iy6b1idqypc5lv0hq-linux-6.15.0-dev/lib/modules/6.15.0-cachyos/source/include/linux/fortify-string.h:690:26: note: in expansion of macro '__fortify_memcpy_chk'
┃        >   690 | #define memcpy(p, q, s)  __fortify_memcpy_chk(p, q, s,                  \
┃        >       |                          ^~~~~~~~~~~~~~~~~~~~
┃        > bus/protocol.c:382:9: note: in expansion of macro 'memcpy'
┃        >   382 |         memcpy(client->chunk_buf_in->data, data, hdr->chunk_offset);
┃        >       |         ^~~~~~
┃        > /nix/store/6lcz8r0ygva68y2iy6b1idqypc5lv0hq-linux-6.15.0-dev/lib/modules/6.15.0-cachyos/source/include/linux/fortify-string.h:114:33: note: in a call to built-in function '__builtin_memcpy'
┃        >   114 | #define __underlying_memcpy     __builtin_memcpy
┃        >       |                                 ^
┃        > /nix/store/6lcz8r0ygva68y2iy6b1idqypc5lv0hq-linux-6.15.0-dev/lib/modules/6.15.0-cachyos/source/include/linux/fortify-string.h:645:9: note: in expansion of macro '__underlying_memcpy'
┃        >   645 |         __underlying_##op(p, q, __copy_size);                           \
┃        >       |         ^~~~~~~~~~~~~
┃        > /nix/store/6lcz8r0ygva68y2iy6b1idqypc5lv0hq-linux-6.15.0-dev/lib/modules/6.15.0-cachyos/source/include/linux/fortify-string.h:690:26: note: in expansion of macro '__fortify_memcpy_chk'
┃        >   690 | #define memcpy(p, q, s)  __fortify_memcpy_chk(p, q, s,                  \
┃        >       |                          ^~~~~~~~~~~~~~~~~~~~
┃        > bus/protocol.c:382:9: note: in expansion of macro 'memcpy'
┃        >   382 |         memcpy(client->chunk_buf_in->data, data, hdr->chunk_offset);
┃        >       |         ^~~~~~
┃        > make[2]: *** [/nix/store/6lcz8r0ygva68y2iy6b1idqypc5lv0hq-linux-6.15.0-dev/lib/modules/6.15.0-cachyos/source/Makefile:2039: .] Error 2
┃        > make[1]: *** [/nix/store/6lcz8r0ygva68y2iy6b1idqypc5lv0hq-linux-6.15.0-dev/lib/modules/6.15.0-cachyos/source/Makefile:248: __sub-make] Error 2
┃        > make[1]: Leaving directory '/build/source'
┃        > make: *** [/nix/store/6lcz8r0ygva68y2iy6b1idqypc5lv0hq-linux-6.15.0-dev/lib/modules/6.15.0-cachyos/source/Makefile:248: __sub-make] Error 2
┃        > make: Leaving directory '/nix/store/6lcz8r0ygva68y2iy6b1idqypc5lv0hq-linux-6.15.0-dev/lib/modules/6.15.0-cachyos/build'
┃        For full logs, run 'nix-store -l /nix/store/dkxxlhvva2r8836rkggw5ndiym9adq1l-xone-0.3-unstable-2024-12-23.drv'.
┣━ Dependency Graph:
┃             ┌─ ⚠ xone-0.3-unstable-2024-12-23 failed with exit code 2 after ⏱ 0s in buildPhase
```
