From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.cc-wrapper: add atomics test
Date: Wed, 15 Nov 2023 22:29:30 +0000
Message-ID: <267717.c1813364437@nixpkgs.nixlore.dev>
In-Reply-To: <267717@nixpkgs.nixlore.dev>
References: <267717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267717#issuecomment-1813364437
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux

```
error: builder for '/nix/store/r7n6j5m0r655jlhyn21kcchy93dawbvw-cc-wrapper-test-gcc-7.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: (.text+0x84c): undefined reference to `__aarch64_ldadd4_relax'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: (.text+0x898): undefined reference to `__aarch64_ldadd4_relax'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: (.text+0x8b0): undefined reference to `__aarch64_ldadd4_relax'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: /nix/store/8qcc8pnxgmskwlsbjrjn3z37sws4g0hd-glibc-2.38-23-static/lib/libc.a(dl-runtime.o): in function `_dl_fixup':
       > (.text+0x164): undefined reference to `__aarch64_swp4_rel'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: /nix/store/8qcc8pnxgmskwlsbjrjn3z37sws4g0hd-glibc-2.38-23-static/lib/libc.a(dl-runtime.o): in function `_dl_profile_fixup':
       > (.text+0x410): undefined reference to `__aarch64_swp4_rel'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: /nix/store/8qcc8pnxgmskwlsbjrjn3z37sws4g0hd-glibc-2.38-23-static/lib/libc.a(dl-sym.o): in function `do_sym':
       > (.text+0x244): undefined reference to `__aarch64_swp4_rel'
       > collect2: error: ld returned 1 exit status
       For full logs, run 'nix log /nix/store/r7n6j5m0r655jlhyn21kcchy93dawbvw-cc-wrapper-test-gcc-7.5.0.drv'.
```

```
error: builder for '/nix/store/s47sdkz4h7h0ki0jqb32qmmddjxqpiji-cc-wrapper-test-gcc-6.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: (.text+0x84c): undefined reference to `__aarch64_ldadd4_relax'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: (.text+0x898): undefined reference to `__aarch64_ldadd4_relax'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: (.text+0x8b0): undefined reference to `__aarch64_ldadd4_relax'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: /nix/store/8qcc8pnxgmskwlsbjrjn3z37sws4g0hd-glibc-2.38-23-static/lib/libc.a(dl-runtime.o): in function `_dl_fixup':
       > (.text+0x164): undefined reference to `__aarch64_swp4_rel'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: /nix/store/8qcc8pnxgmskwlsbjrjn3z37sws4g0hd-glibc-2.38-23-static/lib/libc.a(dl-runtime.o): in function `_dl_profile_fixup':
       > (.text+0x410): undefined reference to `__aarch64_swp4_rel'
       > /nix/store/q5ivgn27vl58cahzng642baihd9sbssp-binutils-2.40/bin/ld: /nix/store/8qcc8pnxgmskwlsbjrjn3z37sws4g0hd-glibc-2.38-23-static/lib/libc.a(dl-sym.o): in function `do_sym':
       > (.text+0x244): undefined reference to `__aarch64_swp4_rel'
       > collect2: error: ld returned 1 exit status
       For full logs, run 'nix log /nix/store/s47sdkz4h7h0ki0jqb32qmmddjxqpiji-cc-wrapper-test-gcc-6.5.0.drv'.
```

These issues are pre-existing and happen in `checking whether compiler builds valid static C binaries...` of `pkgsCross.aarch64-multiplatform.tests.cc-wrapper.gccTests.gcc7Stdenv` and gcc6Stdenv
