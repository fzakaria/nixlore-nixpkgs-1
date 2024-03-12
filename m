From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: Fix static build setting LIBCSTATIC=yes
Date: Tue, 12 Mar 2024 20:06:13 +0000
Message-ID: <268791.c1992485102@nixpkgs.nixlore.dev>
In-Reply-To: <268791@nixpkgs.nixlore.dev>
References: <268791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268791#issuecomment-1992485102
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error, for the record:
```
make -C progs all
make[1]: Entering directory '/build/libcap-2.69/progs'
x86_64-unknown-linux-musl-gcc -O2  -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code -Dlinux -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -I/build/libcap-2.69/progs/../libcap/include/uapi -I/build/libcap-2.69/progs/../libcap/include -c getpcaps.c -o getpcaps.o
x86_64-unknown-linux-musl-gcc -O2  -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code -Wl,-Bstatic getpcaps.o -L/build/libcap-2.69/progs/../libcap -lcap -Wl,-Bdynamic -o getpcaps
/nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: attempted static link of dynamic object `/nix/store/c04iarlahmadmrdj4df4ip6km4rm91al-musl-static-x86_64-unknown-linux-musl-1.2.3/lib/libc.so'
```
