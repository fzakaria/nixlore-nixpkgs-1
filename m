From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_4_19: drop
Date: Fri, 20 Sep 2024 16:38:48 +0000
Message-ID: <343283.c2364113429@nixpkgs.nixlore.dev>
In-Reply-To: <343283@nixpkgs.nixlore.dev>
References: <343283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343283#issuecomment-2364113429
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linuxKernel.packages.linux_5_10.pktgen` fails due to:
```
pktgen> FAILED: app/pktgen.p/pktgen-arp.c.o
pktgen> gcc -Iapp/pktgen.p -Iapp -I../app -Ilib/common -I../lib/common -Ilib/utils -I../lib/utils -Ilib/vec -I../lib/vec -Ilib/plugin -I../lib/plugin -Ilib/cli -I../lib/cli -Ilib/lua -I../lib/lua -I/nix/store/kva1f093lwlncwl2cvvj7b6cln3qv7cs-dpdk-23.11/include -I/nix/store/hy6ywqyzl6biizivil31isdpb5xrv12v-libbsd-0.12.2-dev/include -I/nix/store/k1laas1kx62kdmlnhnmqmandb8i0wiin-numactl-2.0.18-dev/include -I/nix/store/z50i62qdg6d8l234n1pfsbajq6ig3jih-libpcap-1.10.4/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -Werror -DALLOW_EXPERIMENTAL_API -D_GNU_SOURCE -Wno-pedantic -Wno-format-truncation -pthread -include rte_config.h -march=armv8-a+crc -moutline-atomics '-D__PROJECT_VERSION="23.10.0"' -MD -MQ app/pktgen.p/pktgen-arp.c.o -MF app/pktgen.p/pktgen-arp.c.o.d -o app/pktgen.p/pktgen-arp.c.o -c ../app/pktgen-arp.c
pktgen> In file included from /nix/store/970mrbrvg7gnbhgm59smc2vmc5wv91s3-glibc-2.39-52-dev/include/string.h:548,
pktgen>                  from ../lib/cli/cli_scrn.h:22,
pktgen>                  from ../app/pktgen-arp.c:9:
pktgen> In function 'memcpy',
pktgen>     inlined from 'pktgen_process_arp' at ../app/pktgen-arp.c:146:17:
pktgen> /nix/store/970mrbrvg7gnbhgm59smc2vmc5wv91s3-glibc-2.39-52-dev/include/bits/string_fortified.h:29:10: error: argument 1 null where non-null expected [-Werror=nonnull]
pktgen>    29 |   return __builtin___memcpy_chk (__dest, __src, __len,
pktgen>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pktgen>    30 |                                  __glibc_objsize0 (__dest));
pktgen>       |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~
pktgen> /nix/store/970mrbrvg7gnbhgm59smc2vmc5wv91s3-glibc-2.39-52-dev/include/bits/string_fortified.h:29:10: note: in a call to built-in function '__builtin_memcpy'
pktgen> cc1: all warnings being treated as errors
```
