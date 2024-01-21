From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Sun, 21 Jan 2024 09:41:32 +0000
Message-ID: <282286.c1902570912@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1902570912
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I figured out why it doesn't work on aarch64. Crystal's `blake3` dependency builds a static library `libblake3.a`, but default `Makefile` target builds libarary for `x86_64` regardless of the machine architecture. So, `libblake3.a` on my `aarch64` machine contains these files:
```bash
ar -t /nix/store/kh4kh9qczdw0lpmrm9pjg499bqh6iq5p-blake3.cr/blake3c/libblake3.a
blake3.o
blake3_dispatch.o
blake3_portable.o
blake3_sse2.o
blake3_sse41.o
blake3_avx2.o
blake3_avx512.o
blake3_sse2_x86-64_unix.S
blake3_sse41_x86-64_unix.S
blake3_avx2_x86-64_unix.S
blake3_avx512_x86-64_unix.S
```
There is a `Makefile` target for `aarch64`:
```Makefile
blake3_neon.o: blake3_neon.c
	$(CC) $(CFLAGS) $(EXTRAFLAGS) -c $^ -o $@
```
But I don't know, how to redefine this target. I can manually replace `blake3.cr` dependency for `aarch64` with the correct build in the `collision` derivation.
