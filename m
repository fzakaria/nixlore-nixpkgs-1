From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armhf-embedded: revert to gcc default march/mabi
Date: Sun, 02 Feb 2025 13:42:59 +0000
Message-ID: <378817.c2629402268@nixpkgs.nixlore.dev>
In-Reply-To: <378817@nixpkgs.nixlore.dev>
References: <378817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378817#issuecomment-2629402268
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, apparently this is still an issue:

```
arm-none-eabihf-nolibc-gcc> /build/build/./gcc/xgcc -B/build/build/./gcc/  -xc -nostdinc /dev/null -S -o /dev/null -fself-test=../../gcc-14-20241116/gcc/testsuite/selftests
arm-none-eabihf-nolibc-gcc> cc1: error: '8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/ARM-Options.html#index-mfloat-abi-mfloat-abi=hard8;;': selected architecture lacks an FPU
arm-none-eabihf-nolibc-gcc> make[2]: *** [../../gcc-14-20241116/gcc/c/Make-lang.in:153: s-selftest-c] Error 1
```
