From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cubicsdr: fails to launch due to Illegal Instruction
Date: Sat, 22 Feb 2025 22:39:52 +0000
Message-ID: <384082.c2676433377@nixpkgs.nixlore.dev>
In-Reply-To: <384082@nixpkgs.nixlore.dev>
References: <384082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384082#issuecomment-2676433377
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great to hear. I'm pretty sure that now the build should be pure. I don't see any machine-specific flags or assembly files in the compiler invocations any more. Without that change I see `avx2` on my `znver3` machine:

```
gcc -g -O2  -mavx2  -Wall -fPIC -Wno-deprecated -Wno-deprecated-declarations -I. -Iinclude  -c -o src/dotprod/src/dotprod_cccf.avx.o src/dotprod/src/dotprod_cccf.avx.c
gcc -g -O2  -mavx2  -Wall -fPIC -Wno-deprecated -Wno-deprecated-declarations -I. -Iinclude  -c -o src/dotprod/src/dotprod_crcf.avx.o src/dotprod/src/dotprod_crcf.avx.c
gcc -g -O2  -mavx2  -Wall -fPIC -Wno-deprecated -Wno-deprecated-declarations -I. -Iinclude  -c -o src/dotprod/src/dotprod_rrrf.avx.o src/dotprod/src/dotprod_rrrf.avx.c
```

@lasandell, since you're the maintainer of `cubicsdr` I'd greatly appreciate if you could review and/or approve the patch: `liquid-dsp` is unmaintained.
