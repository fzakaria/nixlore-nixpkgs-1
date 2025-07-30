From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Wed, 30 Jul 2025 19:54:44 +0000
Message-ID: <402198.c3137635422@nixpkgs.nixlore.dev>
In-Reply-To: <402198@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#issuecomment-3137635422
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `linuxPackages_latest.perf` fails to build on `staging` after e9b2edb4916328647571aee01b2a83c02e585df5 `linux: un-simplify toolchain selection` as:


```
$ nix build -L --no-link github:NixOS/nixpkgs/staging#linuxPackages_latest.perf
...
perf-linux>   BUILD:   Doing 'make -j16' parallel build
perf-linux> make[1]: which: No such file or directory
perf-linux> Warning: Kernel ABI header differences:
perf-linux>   diff -u tools/include/uapi/linux/kvm.h include/uapi/linux/kvm.h
perf-linux>   diff -u tools/arch/x86/include/asm/cpufeatures.h arch/x86/include/asm/cpufeatures.h
perf-linux>   diff -u tools/arch/x86/include/uapi/asm/kvm.h arch/x86/include/uapi/asm/kvm.h
perf-linux>   diff -u tools/arch/arm64/include/asm/cputype.h arch/arm64/include/asm/cputype.h
perf-linux> make[2]: which: No such file or directory
perf-linux> Makefile.config:462: *** No gnu/libc-version.h found, please install glibc-dev[el].  Stop.
perf-linux> make[1]: *** [Makefile.perf:290: sub-make] Error 2
perf-linux> make: *** [Makefile:76: all] Error 2
```
