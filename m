From: "al42and" <al42and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Thu, 30 Nov 2023 11:58:04 +0000
Message-ID: <270525.c1833625894@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1833625894
X-GitHub-Login: al42and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `objdump result/bin/gmx -d > binary.asm`

Since Nix is building GROMACS with `DBUILD_SHARED_LIBS=ON`, it will be better to look at `lib/libgromacs.so`. That's where most of the code is.

> So i think it is just logging from CMake without an impact on the actual build.

Yes, that sounds right. GROMACS is running CPU detection (it's a bit more involved than just listing the supported features; e.g. AVX512 is supported on Intel Tiger Lake CPUs, but AVX2 is faster) only to select its SIMD layer.

There was no dedicated effort put into build reproducibility, but setting `GMX_SIMD` manually should be enough to produce a "compatible" binary, regardless of the builder's CPU. If not, it's a bug.

> I see that we build GROMACS with something called "HWLOC" enabled. Is this a library for detecting available ISAs at runtime?

GROMACS uses it for CPU detection (number of cores/threads, NUMA topology), but not specifically for ISA (that's fixed at compile time).

> There's a possibility we're seeing code from some special branches that are never chosen unless these instructions are supported by the host

GROMACS does not do that (yet), but it links to libraries like FFTW3 which might contain optimized code for different architectures with runtime dispatch.
