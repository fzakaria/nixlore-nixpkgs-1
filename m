From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: 1.0.20240711 -> 1.0.20241112
Date: Mon, 31 Mar 2025 13:38:46 +0000
Message-ID: <386367.c2766267196@nixpkgs.nixlore.dev>
In-Reply-To: <386367@nixpkgs.nixlore.dev>
References: <386367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386367#issuecomment-2766267196
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I forgot to test old kernels.
Here is build error, maybe someone knows how to fix it?

```
Hunk #1 succeeded at 75 with fuzz 3 (offset -1 lines).
patching file netlink.c
patching file netlink.h
  CC [M]  /build/source/src/generated/main.o
  CC [M]  /build/source/src/generated/noise.o
  CC [M]  /build/source/src/generated/device.o
  CC [M]  /build/source/src/generated/peer.o
  CC [M]  /build/source/src/generated/timers.o
  CC [M]  /build/source/src/generated/queueing.o
  CC [M]  /build/source/src/generated/send.o
  CC [M]  /build/source/src/generated/receive.o
  CC [M]  /build/source/src/generated/socket.o
  CC [M]  /build/source/src/generated/peerlookup.o
  CC [M]  /build/source/src/generated/allowedips.o
  CC [M]  /build/source/src/generated/ratelimiter.o
  CC [M]  /build/source/src/generated/cookie.o
  CC [M]  /build/source/src/generated/netlink.o
/build/source/src/generated/netlink.c: In function 'generate_ipv6_address_with_prefix':
/build/source/src/generated/netlink.c:251:47: error: implicit declaration of function 'get_random_u8'; did you mean 'get_random_u64'? [-Werror=implicit-f
unction-declaration]
  251 |                         addr[prefix_bytes] |= get_random_u8() & ~mask;
      |                                               ^~~~~~~~~~~~~
      |                                               get_random_u64
cc1: some warnings being treated as errors
make[2]: *** [/nix/store/dy1ffbazvid15qs6acn0f2nizsz3g7cp-linux-5.15.178-dev/lib/modules/5.15.178/source/scripts/Makefile.build:289: /build/source/src/ge
nerated/netlink.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/dy1ffbazvid15qs6acn0f2nizsz3g7cp-linux-5.15.178-dev/lib/modules/5.15.178/source/Makefile:1906: /build/source/src/generated] Erro
r 2
make: *** [Makefile:94: module] Error 2
```
