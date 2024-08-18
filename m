From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: update darwin support patch to 11.5.0
Date: Sun, 18 Aug 2024 14:21:35 +0000
Message-ID: <335554.c2295280987@nixpkgs.nixlore.dev>
In-Reply-To: <335554@nixpkgs.nixlore.dev>
References: <335554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335554#issuecomment-2295280987
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My environment is as follows:
```
> nix-shell -p nix-info --run "nix-info -m"
install: skipping file '/dev/fd/63', as it was replaced while being copied
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
And the error log from `nix-shell -p pkgs.gcc11` (before applying this PR):

  Error Log
<pre>`
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
$CPATH is `/nix/store/vb7baj6dq2mvynfh6zmwxz57w83h7w0q-zlib-1.3.1-dev/include'
$LIBRARY_PATH is `/nix/store/y1wp3g6pibvvfjbh5f2k4h2rn140sd1w-zlib-1.3.1/lib'
/nix/store/r3yx58nvr5znhwx3478xs7zaqcpzmlwk-stdenv-darwin/setup: line 268: /nix/store/2wdcsq99cxgcqymfygwvqby4slcrb1nb-cctools-binutils-darwin-wrapper-1010.6/nix-support/libc-ldflags-before: No such file or directory
/nix/store/r3yx58nvr5znhwx3478xs7zaqcpzmlwk-stdenv-darwin/setup: line 268: /nix/store/2wdcsq99cxgcqymfygwvqby4slcrb1nb-cctools-binutils-darwin-wrapper-1010.6/nix-support/libc-ldflags-before: No such file or directory
unpacking source archive /nix/store/88r55xwbifxajhamwd40mh0gdygss920-gcc-11.5.0.tar.xz
source root is gcc-11.5.0
setting SOURCE_DATE_EPOCH to timestamp 1721369561 of file gcc-11.5.0/MD5SUMS
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
applying patch /nix/store/8bl27bnyrs5s6hw33xvbh5msxh5zsqjy-fix-bug-80431.patch
patching file gcc/cp/tree.c
Hunk #1 succeeded at 3252 (offset 10 lines).
patching file gcc/testsuite/g++.dg/cpp0x/nsdmi-virtual1a.C
applying patch /nix/store/pz03lhak99nzyyni72m14zsjzfjvqvr8-no-sys-dirs.patch
patching file gcc/cppdefault.c
patching file gcc/gcc.c
Hunk #1 succeeded at 1588 (offset 426 lines).
applying patch /nix/store/k346ih554hrnzq136jps90xq7v11z3vc-no-sys-dirs-riscv.patch
patching file gcc/config/riscv/linux.h
Hunk #1 succeeded at 71 (offset 2 lines).
applying patch /nix/store/632b0y5mkcdwbsw2g3xh5qznw2vv5axr-ppc-musl.patch
patching file gcc/config/rs6000/sysv4.h
Hunk #1 succeeded at 966 (offset -30 lines).
applying patch /nix/store/m4q8mcyx12nr1dabsk2z88g8nnqg5j51-ff4bf326d03e750a8d4905ea49425fe7d15a04b8..gcc-11.4-darwin-r0.diff
patching file Makefile.def
patching file Makefile.in
patching file Makefile.tpl
patching file c++tools/resolver.cc
patching file c++tools/resolver.h
patching file c++tools/server.cc
patching file config/gcc-plugin.m4
patching file config/mh-darwin
patching file configure
patching file configure.ac
patching file fixincludes/configure
patching file gcc/Makefile.in
patching file gcc/aclocal.m4
patching file gcc/ada/gcc-interface/Make-lang.in
patching file gcc/ada/gcc-interface/Makefile.in
Hunk #1 FAILED at 793.
1 out of 1 hunk FAILED -- saving rejects to file gcc/ada/gcc-interface/Makefile.in.rej
patching file gcc/ada/gcc-interface/decl.c
patching file gcc/ada/sigtramp-ios.c
patching file gcc/builtins.def
patching file gcc/c-family/c-attribs.c
Hunk #3 succeeded at 4117 (offset -4 lines).
patching file gcc/c-family/c-opts.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file gcc/c-family/c-opts.c.rej
patching file gcc/c-family/c-pch.c
Hunk #4 succeeded at 371 (offset -1 lines).
patching file gcc/c/c-decl.c
Hunk #7 succeeded at 9026 (offset 15 lines).
Hunk #8 succeeded at 10819 (offset 15 lines).
patching file gcc/c/c-tree.h
patching file gcc/c/c-typeck.c
patching file gcc/calls.c
patching file gcc/calls.h
patching file gcc/common.opt
patching file gcc/config.gcc
patching file gcc/config.host
patching file gcc/config.in
Hunk #3 succeeded at 2239 (offset 12 lines).
patching file gcc/config/aarch64/aarch64-builtins.c
patching file gcc/config/aarch64/aarch64-c.c
Hunk #1 succeeded at 369 (offset 5 lines).
patching file gcc/config/aarch64/aarch64-protos.h
patching file gcc/config/aarch64/aarch64-sve-builtins.cc
patching file gcc/config/aarch64/aarch64.c
Hunk #26 succeeded at 10434 (offset 58 lines).
Hunk #27 succeeded at 10442 (offset 58 lines).
Hunk #28 succeeded at 10460 (offset 58 lines).
Hunk #29 succeeded at 10516 (offset 58 lines).
Hunk #30 succeeded at 11249 (offset 58 lines).
Hunk #31 succeeded at 11455 (offset 58 lines).
Hunk #32 succeeded at 11781 (offset 58 lines).
Hunk #33 succeeded at 11812 (offset 58 lines).
Hunk #34 succeeded at 11872 (offset 58 lines).
Hunk #35 succeeded at 11886 (offset 58 lines).
Hunk #36 succeeded at 12034 (offset 58 lines).
Hunk #37 succeeded at 12511 (offset 58 lines).
Hunk #38 succeeded at 12552 (offset 58 lines).
Hunk #39 succeeded at 12656 (offset 58 lines).
Hunk #40 succeeded at 14749 (offset 58 lines).
Hunk #41 succeeded at 17940 (offset 58 lines).
Hunk #42 succeeded at 18859 (offset 58 lines).
Hunk #43 succeeded at 18898 (offset 58 lines).
Hunk #44 succeeded at 18928 (offset 58 lines).
Hunk #45 succeeded at 19076 (offset 58 lines).
Hunk #46 succeeded at 19087 (offset 58 lines).
Hunk #47 succeeded at 19165 (offset 58 lines).
Hunk #48 succeeded at 19262 (offset 58 lines).
Hunk #49 succeeded at 19449 (offset 58 lines).
Hunk #50 succeeded at 19531 (offset 58 lines).
Hunk #51 succeeded at 20317 (offset 58 lines).
Hunk #52 succeeded at 20337 (offset 58 lines).
Hunk #53 succeeded at 22199 (offset 58 lines).
Hunk #54 succeeded at 22262 (offset 58 lines).
Hunk #55 succeeded at 22898 (offset 60 lines).
Hunk #56 succeeded at 22916 (offset 60 lines).
Hunk #57 succeeded at 22934 (offset 60 lines).
Hunk #58 succeeded at 25884 (offset 60 lines).
Hunk #59 succeeded at 26647 (offset 70 lines).
Hunk #60 succeeded at 26870 (offset 70 lines).
Hunk #61 succeeded at 26965 (offset 70 lines).
Hunk #62 succeeded at 27307 (offset 70 lines).
patching file gcc/config/aarch64/aarch64.h
Hunk #3 succeeded at 994 (offset 10 lines).
Hunk #4 succeeded at 1295 (offset 10 lines).
Hunk #5 succeeded at 1315 (offset 10 lines).
patching file gcc/config/aarch64/aarch64.md
Hunk #3 succeeded at 6741 (offset 1 line).
Hunk #4 succeeded at 6755 (offset 1 line).
patching file gcc/config/aarch64/aarch64.opt
patching file gcc/config/aarch64/constraints.md
patching file gcc/config/aarch64/falkor-tag-collision-avoidance.c
patching file gcc/config/aarch64/predicates.md
patching file gcc/config/avr/avr.c
patching file gcc/config/darwin-driver.c
patching file gcc/config/darwin.c
Hunk #2 succeeded at 129 (offset 13 lines).
Hunk #3 succeeded at 145 (offset 13 lines).
Hunk #4 succeeded at 1063 (offset 13 lines).
Hunk #5 succeeded at 1219 (offset 13 lines).
Hunk #6 succeeded at 1964 with fuzz 2 (offset 28 lines).
Hunk #7 succeeded at 2270 (offset 29 lines).
Hunk #8 succeeded at 3120 (offset 57 lines).
Hunk #9 FAILED at 3630.
Hunk #10 FAILED at 3658.
2 out of 10 hunks FAILED -- saving rejects to file gcc/config/darwin.c.rej
patching file gcc/config/darwin.h
Hunk #3 succeeded at 297 with fuzz 2.
Hunk #4 succeeded at 415 (offset 2 lines).
Hunk #5 succeeded at 495 (offset 2 lines).
Hunk #6 succeeded at 517 (offset 2 lines).
Hunk #7 FAILED at 526.
Hunk #8 succeeded at 569 (offset 7 lines).
Hunk #9 succeeded at 596 (offset 7 lines).
1 out of 9 hunks FAILED -- saving rejects to file gcc/config/darwin.h.rej
patching file gcc/config/darwin.opt
Hunk #1 succeeded at 241 (offset 4 lines).
patching file gcc/config/host-darwin.c
patching file gcc/config/host-darwin.h
patching file gcc/config/host-hpux.c
patching file gcc/config/host-linux.c
patching file gcc/config/host-netbsd.c
patching file gcc/config/host-openbsd.c
patching file gcc/config/host-solaris.c
patching file gcc/config/i386/darwin.h
patching file gcc/config/i386/host-mingw32.c
patching file gcc/config/i386/i386.c
Hunk #1 succeeded at 23916 (offset 60 lines).
patching file gcc/config/i386/i386.h
Hunk #1 succeeded at 955 (offset 2 lines).
patching file gcc/config/pa/pa.c
patching file gcc/config/rs6000/rs6000.c
Hunk #1 succeeded at 20233 (offset -8 lines).
Hunk #2 succeeded at 20937 (offset -8 lines).
Hunk #3 succeeded at 20996 (offset -8 lines).
patching file gcc/configure
Hunk #8 FAILED at 3759.
Hunk #9 succeeded at 17653 (offset 23 lines).
Hunk #10 succeeded at 17711 (offset 23 lines).
Hunk #11 FAILED at 19486.
Hunk #12 FAILED at 19592.
Hunk #13 succeeded at 20491 (offset 23 lines).
Hunk #14 succeeded at 20549 (offset 23 lines).
Hunk #15 succeeded at 22918 (offset 23 lines).
Hunk #16 FAILED at 30821.
Hunk #17 FAILED at 30844.
Hunk #18 FAILED at 30865.
Hunk #19 succeeded at 30960 with fuzz 1 (offset 80 lines).
Hunk #20 succeeded at 32406 (offset 80 lines).
Hunk #21 succeeded at 32449 (offset 80 lines).
Hunk #22 succeeded at 32611 (offset 80 lines).
Hunk #23 succeeded at 33135 (offset 80 lines).
6 out of 23 hunks FAILED -- saving rejects to file gcc/configure.rej
patching file gcc/configure.ac
Hunk #1 FAILED at 236.
Hunk #2 succeeded at 2543 (offset 22 lines).
Hunk #3 FAILED at 6344.
Hunk #4 FAILED at 6365.
Hunk #5 FAILED at 6382.
Hunk #6 FAILED at 6391.
Hunk #7 succeeded at 7678 (offset 45 lines).
5 out of 7 hunks FAILED -- saving rejects to file gcc/configure.ac.rej
patching file gcc/coretypes.h
patching file gcc/cp/call.c
Hunk #1 succeeded at 9430 (offset -5 lines).
Hunk #2 succeeded at 9507 (offset -5 lines).
patching file gcc/cp/class.c
Hunk #1 succeeded at 5769 (offset 1 line).
Hunk #2 succeeded at 5798 (offset 1 line).
patching file gcc/cp/cp-tree.h
Hunk #1 succeeded at 6504 (offset 1 line).
patching file gcc/cp/decl.c
Hunk #2 succeeded at 11835 (offset 2 lines).
Hunk #3 succeeded at 14498 (offset 2 lines).
Hunk #4 succeeded at 14594 (offset 2 lines).
patching file gcc/cp/decl.h
patching file gcc/cp/decl2.c
patching file gcc/cp/g++spec.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file gcc/cp/g++spec.c.rej
patching file gcc/cp/module.cc
patching file gcc/cp/name-lookup.c
patching file gcc/cp/parser.c
patching file gcc/cp/typeck.c
patching file gcc/cp/typeck2.c
patching file gcc/doc/extend.texi
patching file gcc/doc/gty.texi
patching file gcc/doc/invoke.texi
Hunk #3 succeeded at 16124 (offset 2 lines).
Hunk #4 succeeded at 16192 (offset 2 lines).
patching file gcc/doc/tm.texi
patching file gcc/doc/tm.texi.in
patching file gcc/function.c
patching file gcc/function.h
patching file gcc/gcc.c
patching file gcc/gengtype-state.c
patching file gcc/gengtype.c
patching file gcc/gengtype.h
patching file gcc/ggc-common.c
patching file gcc/ggc-tests.c
patching file gcc/ggc.h
patching file gcc/ginclude/stddef.h
patching file gcc/hash-map.h
patching file gcc/hash-set.h
patching file gcc/hash-table.h
patching file gcc/hash-traits.h
patching file gcc/hosthooks-def.h
patching file gcc/hosthooks.h
patching file gcc/jit/Make-lang.in
Hunk #1 succeeded at 69 (offset 10 lines).
patching file gcc/machmode.h
patching file gcc/objc/objc-act.c
Hunk #1 succeeded at 1305 (offset 3 lines).
Hunk #2 succeeded at 1443 (offset 3 lines).
Hunk #3 succeeded at 1722 (offset 3 lines).
Hunk #4 succeeded at 1756 (offset 3 lines).
Hunk #5 succeeded at 1809 (offset 3 lines).
Hunk #6 succeeded at 1823 (offset 3 lines).
Hunk #7 FAILED at 3380.
Hunk #8 FAILED at 3393.
Hunk #9 succeeded at 4604 (offset 3 lines).
Hunk #10 succeeded at 5031 (offset 3 lines).
Hunk #11 succeeded at 5497 (offset 3 lines).
Hunk #12 succeeded at 5508 (offset 3 lines).
Hunk #13 succeeded at 5820 (offset 3 lines).
Hunk #14 succeeded at 7002 (offset 3 lines).
Hunk #15 succeeded at 7114 (offset 3 lines).
Hunk #16 succeeded at 7147 (offset 3 lines).
Hunk #17 succeeded at 8176 (offset 3 lines).
Hunk #18 succeeded at 8221 (offset 3 lines).
Hunk #19 succeeded at 8275 (offset 3 lines).
Hunk #20 succeeded at 8302 (offset 3 lines).
Hunk #21 succeeded at 8321 (offset 3 lines).
Hunk #22 succeeded at 8347 (offset 3 lines).
Hunk #23 succeeded at 8358 (offset 3 lines).
Hunk #24 succeeded at 8377 (offset 3 lines).
Hunk #25 succeeded at 8418 (offset 3 lines).
Hunk #26 succeeded at 8949 (offset 3 lines).
Hunk #27 succeeded at 9682 (offset 3 lines).
Hunk #28 FAILED at 9704.
3 out of 28 hunks FAILED -- saving rejects to file gcc/objc/objc-act.c.rej
patching file gcc/objc/objc-next-metadata-tags.h
patching file gcc/objc/objc-next-runtime-abi-01.c
patching file gcc/objc/objc-next-runtime-abi-02.c
Hunk #2 succeeded at 181 (offset 1 line).
Hunk #3 FAILED at 238.
Hunk #4 succeeded at 252 with fuzz 2 (offset 5 lines).
Hunk #5 FAILED at 504.
Hunk #6 FAILED at 1032.
Hunk #7 FAILED at 1672.
Hunk #8 FAILED at 1691.
Hunk #9 FAILED at 1737.
Hunk #10 FAILED at 1787.
Hunk #11 FAILED at 1804.
Hunk #12 FAILED at 1850.
Hunk #13 FAILED at 2118.
Hunk #14 succeeded at 2327 with fuzz 2 (offset 6 lines).
10 out of 14 hunks FAILED -- saving rejects to file gcc/objc/objc-next-runtime-abi-02.c.rej
patching file gcc/objc/objc-runtime-shared-support.c
patching file gcc/output.h
patching file gcc/poly-int.h
patching file gcc/print-tree.c
patching file gcc/stringpool.c
patching file gcc/target.def
patching file gcc/target.h
patching file gcc/targhooks.c
patching file gcc/targhooks.h
patching file gcc/testsuite/g++.dg/abi/aarch64_guard1.C
patching file gcc/testsuite/g++.dg/abi/arm_va_list.C
patching file gcc/testsuite/g++.dg/ext/arm-bf16/bf16-mangle-aarch64-1.C
patching file gcc/testsuite/g++.dg/modules/bad-mapper-1.C
patching file gcc/testsuite/g++.dg/torture/darwin-cfstring-3.C
patching file gcc/testsuite/g++.target/aarch64/bitfield-abi-warning-align16-O2-extra.C
patching file gcc/testsuite/g++.target/aarch64/bitfield-abi-warning-align16-O2.C
patching file gcc/testsuite/g++.target/aarch64/bitfield-abi-warning-align32-O2-extra.C
patching file gcc/testsuite/g++.target/aarch64/bitfield-abi-warning-align32-O2.C
patching file gcc/testsuite/g++.target/aarch64/bitfield-abi-warning-align8-O2.C
patching file gcc/testsuite/g++.target/aarch64/no_unique_address_1.C
patching file gcc/testsuite/g++.target/aarch64/no_unique_address_2.C
patching file gcc/testsuite/g++.target/aarch64/sve/aarch64-sve.exp
patching file gcc/testsuite/g++.target/aarch64/sve/acle/aarch64-sve-acle-asm.exp
patching file gcc/testsuite/g++.target/aarch64/sve/acle/aarch64-sve-acle.exp
patching file gcc/testsuite/g++.target/aarch64/sve2/acle/aarch64-sve2-acle-asm.exp
patching file gcc/testsuite/gcc.dg/builtin-apply2.c
patching file gcc/testsuite/gcc.dg/cwsc1.c
patching file gcc/testsuite/gcc.dg/darwin-segaddr.c
Hunk #1 FAILED at 1.
1 out of 1 hunk FAILED -- saving rejects to file gcc/testsuite/gcc.dg/darwin-segaddr.c.rej
patching file gcc/testsuite/gcc.dg/pr26427.c
patching file gcc/testsuite/gcc.dg/pubtypes-2.c
patching file gcc/testsuite/gcc.dg/pubtypes-3.c
patching file gcc/testsuite/gcc.dg/pubtypes-4.c
patching file gcc/testsuite/gcc.dg/tls/pr78796.c
patching file gcc/testsuite/gcc.dg/torture/darwin-cfstring-3.c
patching file gcc/testsuite/gcc.dg/torture/pr100786.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file gcc/testsuite/gcc.dg/torture/pr100786.c.rej
patching file gcc/testsuite/gcc.dg/torture/stackalign/builtin-apply-2.c
patching file gcc/testsuite/gcc.dg/tree-ssa/stdarg-2.c
patching file gcc/testsuite/gcc.dg/tree-ssa/stdarg-4.c
patching file gcc/testsuite/gcc.dg/tree-ssa/stdarg-5.c
patching file gcc/testsuite/gcc.target/aarch64/aapcs64/aapcs64.exp
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bf16_dup.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bf16_get.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bf16_reinterpret.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bfcvt-compile.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bfcvt-nosimd.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bfcvtnq2-untied.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bfdot-1.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bfdot-2.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bfmlalbt-compile.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/bfmmla-compile.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/vdot-3-1.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/vdot-3-2.c
patching file gcc/testsuite/gcc.target/aarch64/advsimd-intrinsics/vmls_n.c
patching file gcc/testsuite/gcc.target/aarch64/arm_align_max_pwr.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align16-O2-extra.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align16-O2.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align32-O2-extra.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align32-O2.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align8-O2.c
patching file gcc/testsuite/gcc.target/aarch64/c-output-template-2.c
patching file gcc/testsuite/gcc.target/aarch64/c-output-template-3.c
patching file gcc/testsuite/gcc.target/aarch64/c-output-template-4.c
patching file gcc/testsuite/gcc.target/aarch64/dbl_mov_immediate_1.c
patching file gcc/testsuite/gcc.target/aarch64/dwarf-cfa-reg.c
patching file gcc/testsuite/gcc.target/aarch64/inline-lrint_1.c
patching file gcc/testsuite/gcc.target/aarch64/ldp_stp_13.c
patching file gcc/testsuite/gcc.target/aarch64/memset-corner-cases.c
patching file gcc/testsuite/gcc.target/aarch64/no-inline-lrint_1.c
patching file gcc/testsuite/gcc.target/aarch64/pcs_attribute-2.c
patching file gcc/testsuite/gcc.target/aarch64/pr62308.c
patching file gcc/testsuite/gcc.target/aarch64/pr78255.c
patching file gcc/testsuite/gcc.target/aarch64/pr78561.c
patching file gcc/testsuite/gcc.target/aarch64/pr80295.c
patching file gcc/testsuite/gcc.target/aarch64/pr87305.c
patching file gcc/testsuite/gcc.target/aarch64/pr92424-1.c
patching file gcc/testsuite/gcc.target/aarch64/pr94201.c
patching file gcc/testsuite/gcc.target/aarch64/pr94577.c
patching file gcc/testsuite/gcc.target/aarch64/pr97535.c
patching file gcc/testsuite/gcc.target/aarch64/simd_pcs_attribute-2.c
patching file gcc/testsuite/gcc.target/aarch64/simd_pcs_attribute-3.c
Hunk #2 FAILED at 18.
1 out of 2 hunks FAILED -- saving rejects to file gcc/testsuite/gcc.target/aarch64/simd_pcs_attribute-3.c.rej
patching file gcc/testsuite/gcc.target/aarch64/simd_pcs_attribute.c
patching file gcc/testsuite/gcc.target/aarch64/stack-check-cfa-1.c
patching file gcc/testsuite/gcc.target/aarch64/stack-check-cfa-2.c
patching file gcc/testsuite/gcc.target/aarch64/stack-check-cfa-3.c
patching file gcc/testsuite/gcc.target/aarch64/sve/aarch64-sve.exp
patching file gcc/testsuite/gcc.target/aarch64/sve/acle/aarch64-sve-acle-asm.exp
patching file gcc/testsuite/gcc.target/aarch64/sve/acle/aarch64-sve-acle.exp
patching file gcc/testsuite/gcc.target/aarch64/sve/pcs/aarch64-sve-pcs.exp
patching file gcc/testsuite/gcc.target/aarch64/sve2/aarch64-sve2.exp
patching file gcc/testsuite/gcc.target/aarch64/sve2/acle/aarch64-sve2-acle-asm.exp
patching file gcc/testsuite/gcc.target/aarch64/sve2/acle/aarch64-sve2-acle.exp
patching file gcc/testsuite/gcc.target/aarch64/symbol-range-tiny.c
patching file gcc/testsuite/gcc.target/aarch64/uaddw-3.c
patching file gcc/testsuite/gcc.target/i386/memcpy-strategy-10.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file gcc/testsuite/gcc.target/i386/memcpy-strategy-10.c.rej
patching file gcc/testsuite/gcc.target/i386/memcpy-strategy-5.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file gcc/testsuite/gcc.target/i386/memcpy-strategy-5.c.rej
patching file gcc/testsuite/gcc.target/i386/memset-strategy-5.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file gcc/testsuite/gcc.target/i386/memset-strategy-5.c.rej
patching file gcc/testsuite/gcc.target/i386/memset-strategy-7.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file gcc/testsuite/gcc.target/i386/memset-strategy-7.c.rej
patching file gcc/testsuite/gfortran.dg/coarray/caf.exp
patching file gcc/testsuite/gfortran.dg/dg.exp
patching file gcc/testsuite/gfortran.dg/pr95690.f90
patching file gcc/testsuite/lib/asan-dg.exp
patching file gcc/testsuite/lib/atomic-dg.exp
patching file gcc/testsuite/lib/scanasm.exp
patching file gcc/testsuite/lib/target-libpath.exp
patching file gcc/testsuite/lib/target-supports.exp
Hunk #1 succeeded at 5831 (offset 19 lines).
Hunk #2 succeeded at 8054 (offset 19 lines).
Hunk #3 FAILED at 9601.
Hunk #4 succeeded at 11075 (offset 26 lines).
1 out of 4 hunks FAILED -- saving rejects to file gcc/testsuite/lib/target-supports.exp.rej
patching file gcc/testsuite/obj-c++.dg/gnu-api-2-class-meta.mm
patching file gcc/testsuite/obj-c++.dg/gnu-api-2-class.mm
patching file gcc/testsuite/obj-c++.dg/torture/strings/const-cfstring-4.mm
patching file gcc/testsuite/obj-c++.dg/torture/strings/const-str-10.mm
patching file gcc/testsuite/obj-c++.dg/torture/strings/const-str-11.mm
patching file gcc/testsuite/obj-c++.dg/torture/strings/const-str-9.mm
patching file gcc/testsuite/objc.dg/gnu-api-2-class-meta.m
patching file gcc/testsuite/objc.dg/gnu-api-2-class.m
patching file gcc/testsuite/objc.dg/torture/strings/const-cfstring-4.m
patching file gcc/testsuite/objc.dg/torture/strings/const-str-10.m
patching file gcc/testsuite/objc.dg/torture/strings/const-str-11.m
patching file gcc/testsuite/objc.dg/torture/strings/const-str-9.m
patching file gcc/tree-cfg.c
patching file gcc/tree-core.h
patching file gcc/tree-nested.c
Hunk #2 succeeded at 2769 (offset 5 lines).
Hunk #3 succeeded at 3366 (offset 5 lines).
Hunk #4 succeeded at 3498 (offset 5 lines).
Hunk #5 succeeded at 3564 (offset 5 lines).
patching file gcc/tree.c
Hunk #1 succeeded at 10770 (offset 1 line).
Hunk #2 succeeded at 13318 (offset 3 lines).
patching file gcc/tree.h
patching file gcc/value-range.h
patching file gcc/varasm.c
patching file gcc/vec.h
patching file gcc/wide-int.h
patching file libatomic/Makefile.am
patching file libatomic/Makefile.in
patching file libatomic/configure
patching file libatomic/configure.ac
patching file libatomic/testsuite/Makefile.in
patching file libatomic/testsuite/lib/libatomic.exp
patching file libbacktrace/Makefile.in
patching file libbacktrace/configure
patching file libbacktrace/configure.ac
patching file libcc1/Makefile.am
patching file libcc1/Makefile.in
patching file libcc1/configure
patching file libcody/netclient.cc
patching file libcpp/include/line-map.h
patching file libffi/Makefile.am
patching file libffi/Makefile.in
patching file libffi/configure
patching file libffi/configure.ac
patching file libgcc/config.host
patching file libgcc/config/aarch64/lse.S
patching file libgcc/config/aarch64/sfp-machine.h
patching file libgcc/config/t-slibgcc-darwin
patching file libgcc/configure
patching file libgcc/configure.ac
patching file libgcc/libgcc-std.ver.in
patching file libgcc/libgcc2.h
patching file libgfortran/Makefile.am
patching file libgfortran/Makefile.in
patching file libgfortran/configure
patching file libgfortran/configure.ac
patching file libgfortran/configure.host
patching file libgfortran/kinds-override.h
patching file libgfortran/libgfortran.spec.in
Hunk #1 FAILED at 5.
1 out of 1 hunk FAILED -- saving rejects to file libgfortran/libgfortran.spec.in.rej
patching file libgfortran/mk-kinds-h.sh
patching file libgo/configure
patching file libgo/configure.ac
patching file libgomp/Makefile.am
patching file libgomp/Makefile.in
Hunk #2 succeeded at 547 (offset 1 line).
patching file libgomp/configure
Hunk #1 succeeded at 693 (offset 1 line).
Hunk #2 succeeded at 834 (offset 1 line).
Hunk #3 succeeded at 1495 (offset 1 line).
Hunk #4 succeeded at 9621 (offset 1 line).
Hunk #5 succeeded at 9679 (offset 1 line).
Hunk #6 FAILED at 11476.
Hunk #7 FAILED at 11582.
Hunk #8 succeeded at 11844 (offset 1 line).
Hunk #9 succeeded at 13527 (offset 1 line).
Hunk #10 succeeded at 13585 (offset 1 line).
Hunk #11 succeeded at 17399 (offset 93 lines).
2 out of 11 hunks FAILED -- saving rejects to file libgomp/configure.rej
patching file libgomp/configure.ac
patching file libiberty/aclocal.m4
patching file libiberty/configure
patching file libiberty/configure.ac
patching file libiberty/simple-object-mach-o.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file libiberty/simple-object-mach-o.c.rej
patching file libitm/Makefile.am
patching file libitm/Makefile.in
patching file libitm/config/aarch64/sjlj.S
patching file libitm/configure
patching file libitm/configure.ac
patching file libitm/configure.tgt
patching file libitm/testsuite/lib/libitm.exp
patching file libitm/testsuite/libitm.c++/c++.exp
patching file libobjc/Makefile.in
patching file libobjc/configure
patching file libobjc/configure.ac
patching file liboffloadmic/configure
patching file liboffloadmic/configure.ac
patching file liboffloadmic/plugin/Makefile.in
patching file liboffloadmic/plugin/aclocal.m4
patching file liboffloadmic/plugin/configure
patching file liboffloadmic/plugin/configure.ac
patching file libphobos/configure
patching file libphobos/configure.ac
patching file libphobos/libdruntime/Makefile.am
patching file libphobos/libdruntime/Makefile.in
patching file libphobos/src/Makefile.am
patching file libphobos/src/Makefile.in
patching file libphobos/testsuite/lib/libphobos.exp
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file libphobos/testsuite/lib/libphobos.exp.rej
patching file libquadmath/Makefile.am
patching file libquadmath/Makefile.in
patching file libquadmath/configure
patching file libquadmath/configure.ac
patching file libsanitizer/asan/Makefile.am
patching file libsanitizer/asan/Makefile.in
patching file libsanitizer/configure
patching file libsanitizer/configure.ac
patching file libsanitizer/hwasan/Makefile.am
patching file libsanitizer/hwasan/Makefile.in
patching file libsanitizer/lsan/Makefile.am
patching file libsanitizer/lsan/Makefile.in
patching file libsanitizer/tsan/Makefile.am
patching file libsanitizer/tsan/Makefile.in
patching file libsanitizer/ubsan/Makefile.am
patching file libsanitizer/ubsan/Makefile.in
patching file libssp/Makefile.am
patching file libssp/Makefile.in
patching file libssp/configure
patching file libssp/configure.ac
patching file libstdc++-v3/configure
Hunk #1 FAILED at 776.
Hunk #2 succeeded at 913 (offset 2 lines).
Hunk #3 succeeded at 1600 (offset 2 lines).
Hunk #4 succeeded at 10354 (offset 2 lines).
Hunk #5 succeeded at 10412 (offset 2 lines).
Hunk #6 FAILED at 12229.
Hunk #7 FAILED at 12335.
Hunk #8 succeeded at 13219 (offset 2 lines).
Hunk #9 succeeded at 13277 (offset 2 lines).
Hunk #10 succeeded at 15672 with fuzz 2 (offset 2 lines).
Hunk #11 FAILED at 16079.
Hunk #12 FAILED at 16114.
Hunk #13 FAILED at 16149.
Hunk #14 FAILED at 16185.
Hunk #15 FAILED at 16338.
Hunk #16 FAILED at 16380.
Hunk #17 FAILED at 16414.
Hunk #18 succeeded at 78579 with fuzz 1 (offset 242 lines).
10 out of 18 hunks FAILED -- saving rejects to file libstdc++-v3/configure.rej
patching file libstdc++-v3/configure.ac
Hunk #1 succeeded at 97 with fuzz 2.
patching file libstdc++-v3/src/Makefile.am
patching file libstdc++-v3/src/Makefile.in
patching file libtool.m4
patching file libvtv/configure
patching file libvtv/configure.ac
patching file lto-plugin/Makefile.in
patching file lto-plugin/configure
patching file lto-plugin/configure.ac
patching file zlib/configure
patching file zlib/configure.ac
patching file README.md
patching file gcc/config/aarch64/darwin.h
patching file gcc/config/aarch64/darwinpcs.md
patching file gcc/config/aarch64/host-aarch64-darwin.c
patching file gcc/config/aarch64/t-aarch64-darwin
patching file gcc/config/aarch64/x-darwin
patching file gcc/cumulative-args.h
patching file gcc/testsuite/g++.dg/cpp0x/pr106435-b.cc
patching file gcc/testsuite/g++.dg/cpp0x/pr106435.C
patching file gcc/testsuite/g++.dg/cpp0x/pr106435.h
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-1.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-2.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-3.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-4.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-5.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-6.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-7.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-8.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-9.C
patching file gcc/testsuite/gcc.dg/attr-unavailable-1.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-2.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-3.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-4.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-5.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-6.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/aarch64-darwin.exp
patching file gcc/testsuite/gcc.target/aarch64/darwin/complex-in-regs.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d1.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-00.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-01.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-02.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-03.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-04.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d3.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d4.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/float128-00.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/homogeneous-aggr.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/k+r-00.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/tu-accesses-0.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/variadic-00.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/variadic-01.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/variadic-02.c
patching file gcc/testsuite/obj-c++.dg/attributes/method-unavailable-1.mm
patching file gcc/testsuite/obj-c++.dg/attributes/method-unavailable-2.mm
patching file gcc/testsuite/obj-c++.dg/attributes/method-unavailable-3.mm
The next patch would create the file gcc/testsuite/obj-c++.dg/pr101666-0.mm,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
The next patch would create the file gcc/testsuite/obj-c++.dg/pr101666-1.mm,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
The next patch would create the file gcc/testsuite/obj-c++.dg/pr101666.inc,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
patching file gcc/testsuite/obj-c++.dg/property/at-property-unavailable-1.mm
patching file gcc/testsuite/obj-c++.dg/property/at-property-unavailable-2.mm
patching file gcc/testsuite/obj-c++.dg/property/dotsyntax-unavailable-1.mm
patching file gcc/testsuite/objc.dg/attributes/method-unavailable-1.m
patching file gcc/testsuite/objc.dg/attributes/method-unavailable-2.m
patching file gcc/testsuite/objc.dg/attributes/method-unavailable-3.m
The next patch would create the file gcc/testsuite/objc.dg/pr101666-0.m,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
The next patch would create the file gcc/testsuite/objc.dg/pr101666-1.m,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
The next patch would create the file gcc/testsuite/objc.dg/pr101666.inc,
which already exists!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored
patching file gcc/testsuite/objc.dg/property/at-property-unavailable-1.m
patching file gcc/testsuite/objc.dg/property/at-property-unavailable-2.m
patching file gcc/testsuite/objc.dg/property/dotsyntax-unavailable-1.m
patching file libgcc/config/aarch64/heap-trampoline.c
patching file libgcc/config/aarch64/t-darwin
patching file libgcc/config/aarch64/t-heap-trampoline
patching file libgcc/config/i386/heap-trampoline.c
patching file libgcc/config/i386/t-heap-trampoline
patching file libgcc/config/t-darwin-rpath
patching file libgfortran/config/fpu-aarch64.h
`</pre>

It seems that even after this PR, the issue has not been resolved.
And the error log from `nix-build -A gcc11` (after applying this PR):

Error log
<pre>`
install: skipping file '/dev/fd/63', as it was replaced while being copied
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
$CPATH is `/nix/store/vb7baj6dq2mvynfh6zmwxz57w83h7w0q-zlib-1.3.1-dev/include'
$LIBRARY_PATH is `/nix/store/y1wp3g6pibvvfjbh5f2k4h2rn140sd1w-zlib-1.3.1/lib'
/nix/store/r3yx58nvr5znhwx3478xs7zaqcpzmlwk-stdenv-darwin/setup: line 268: /nix/store/2wdcsq99cxgcqymfygwvqby4slcrb1nb-cctools-binutils-darwin-wrapper-1010.6/nix-support/libc-ldflags-before: No such file or directory
/nix/store/r3yx58nvr5znhwx3478xs7zaqcpzmlwk-stdenv-darwin/setup: line 268: /nix/store/2wdcsq99cxgcqymfygwvqby4slcrb1nb-cctools-binutils-darwin-wrapper-1010.6/nix-support/libc-ldflags-before: No such file or directory
unpacking source archive /nix/store/88r55xwbifxajhamwd40mh0gdygss920-gcc-11.5.0.tar.xz
source root is gcc-11.5.0
setting SOURCE_DATE_EPOCH to timestamp 1721369561 of file gcc-11.5.0/MD5SUMS
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
install: skipping file '/dev/fd/63', as it was replaced while being copied
applying patch /nix/store/8bl27bnyrs5s6hw33xvbh5msxh5zsqjy-fix-bug-80431.patch
patching file gcc/cp/tree.c
Hunk #1 succeeded at 3252 (offset 10 lines).
patching file gcc/testsuite/g++.dg/cpp0x/nsdmi-virtual1a.C
applying patch /nix/store/pz03lhak99nzyyni72m14zsjzfjvqvr8-no-sys-dirs.patch
patching file gcc/cppdefault.c
patching file gcc/gcc.c
Hunk #1 succeeded at 1588 (offset 426 lines).
applying patch /nix/store/k346ih554hrnzq136jps90xq7v11z3vc-no-sys-dirs-riscv.patch
patching file gcc/config/riscv/linux.h
Hunk #1 succeeded at 71 (offset 2 lines).
applying patch /nix/store/632b0y5mkcdwbsw2g3xh5qznw2vv5axr-ppc-musl.patch
patching file gcc/config/rs6000/sysv4.h
Hunk #1 succeeded at 966 (offset -30 lines).
applying patch /nix/store/7bricrm3r5rvdb76yb3zws7v46zjs48j-5cc4c42a0d4de08715c2eef8715ad5b2e92a23b6..gcc-11.5-darwin-r0.diff
patching file Makefile.def
patching file Makefile.in
patching file c++tools/Makefile.in
patching file c++tools/configure
patching file c++tools/configure.ac
patching file c++tools/resolver.cc
patching file c++tools/resolver.h
patching file c++tools/server.cc
patching file config/gcc-plugin.m4
patching file configure
patching file configure.ac
patching file contrib/compare-debug
patching file fixincludes/Makefile.in
patching file fixincludes/configure
patching file fixincludes/configure.ac
patching file fixincludes/fixincl.x
patching file fixincludes/inclhack.def
patching file gcc/Makefile.in
patching file gcc/aclocal.m4
patching file gcc/ada/Makefile.rtl
patching file gcc/ada/gcc-interface/Make-lang.in
patching file gcc/ada/gcc-interface/Makefile.in
patching file gcc/ada/gcc-interface/decl.c
patching file gcc/ada/init.c
patching file gcc/ada/sigtramp-ios.c
patching file gcc/analyzer/diagnostic-manager.cc
patching file gcc/builtins.c
patching file gcc/builtins.def
patching file gcc/c-family/c-attribs.c
patching file gcc/c-family/c-common.c
patching file gcc/c-family/c-common.h
patching file gcc/c-family/c-lex.c
patching file gcc/c-family/c-opts.c
patching file gcc/c-family/c-pch.c
patching file gcc/c-family/c-ppoutput.c
patching file gcc/c-family/c-pragma.h
patching file gcc/c-family/c.opt
patching file gcc/c/c-decl.c
patching file gcc/c/c-lang.c
patching file gcc/c/c-objc-common.c
patching file gcc/c/c-objc-common.h
patching file gcc/c/c-parser.c
patching file gcc/c/c-tree.h
patching file gcc/c/c-typeck.c
patching file gcc/calls.c
patching file gcc/calls.h
patching file gcc/collect2.c
patching file gcc/common.opt
patching file gcc/common/config/aarch64/aarch64-common.c
patching file gcc/config.gcc
patching file gcc/config.host
patching file gcc/config.in
patching file gcc/config/aarch64/aarch64-builtins.c
patching file gcc/config/aarch64/aarch64-c.c
patching file gcc/config/aarch64/aarch64-cores.def
patching file gcc/config/aarch64/aarch64-protos.h
patching file gcc/config/aarch64/aarch64-sve-builtins.cc
patching file gcc/config/aarch64/aarch64-tune.md
patching file gcc/config/aarch64/aarch64.c
patching file gcc/config/aarch64/aarch64.h
patching file gcc/config/aarch64/aarch64.md
patching file gcc/config/aarch64/aarch64.opt
patching file gcc/config/aarch64/constraints.md
patching file gcc/config/aarch64/driver-aarch64.c
patching file gcc/config/aarch64/falkor-tag-collision-avoidance.c
patching file gcc/config/aarch64/iterators.md
patching file gcc/config/aarch64/predicates.md
patching file gcc/config/avr/avr.c
patching file gcc/config/darwin-c.c
patching file gcc/config/darwin-driver.c
patching file gcc/config/darwin-protos.h
patching file gcc/config/darwin.c
patching file gcc/config/darwin.h
patching file gcc/config/darwin.opt
patching file gcc/config/host-darwin.c
patching file gcc/config/host-darwin.h
patching file gcc/config/host-hpux.c
patching file gcc/config/host-linux.c
patching file gcc/config/host-netbsd.c
patching file gcc/config/host-openbsd.c
patching file gcc/config/host-solaris.c
patching file gcc/config/i386/darwin.h
patching file gcc/config/i386/host-mingw32.c
patching file gcc/config/i386/i386.c
patching file gcc/config/i386/i386.h
patching file gcc/config/pa/pa.c
patching file gcc/config/rs6000/darwin.h
patching file gcc/config/rs6000/rs6000.c
patching file gcc/configure
patching file gcc/configure.ac
patching file gcc/coretypes.h
patching file gcc/cp/call.c
patching file gcc/cp/class.c
patching file gcc/cp/cp-lang.c
patching file gcc/cp/cp-objcp-common.c
patching file gcc/cp/cp-objcp-common.h
patching file gcc/cp/cp-tree.h
patching file gcc/cp/decl.c
patching file gcc/cp/decl.h
patching file gcc/cp/decl2.c
patching file gcc/cp/module.cc
patching file gcc/cp/name-lookup.c
patching file gcc/cp/parser.c
patching file gcc/cp/typeck.c
patching file gcc/cp/typeck2.c
patching file gcc/d/Make-lang.in
patching file gcc/doc/contrib.texi
patching file gcc/doc/cpp.texi
patching file gcc/doc/extend.texi
patching file gcc/doc/gty.texi
patching file gcc/doc/install.texi
patching file gcc/doc/invoke.texi
patching file gcc/doc/plugins.texi
patching file gcc/doc/tm.texi
patching file gcc/doc/tm.texi.in
patching file gcc/exec-tool.in
patching file gcc/explow.c
patching file gcc/explow.h
patching file gcc/fortran/gfortran.texi
patching file gcc/fortran/trans-decl.c
patching file gcc/fortran/trans-expr.c
patching file gcc/fortran/trans-types.c
patching file gcc/fortran/trans.h
patching file gcc/function.c
patching file gcc/function.h
patching file gcc/gcc.c
patching file gcc/gengtype-state.c
patching file gcc/gengtype.c
patching file gcc/gengtype.h
patching file gcc/ggc-common.c
patching file gcc/ggc-tests.c
patching file gcc/ggc.h
patching file gcc/ginclude/stddef.h
patching file gcc/hash-map.h
patching file gcc/hash-set.h
patching file gcc/hash-table.h
patching file gcc/hash-traits.h
patching file gcc/hosthooks-def.h
patching file gcc/hosthooks.h
patching file gcc/jit/Make-lang.in
patching file gcc/jit/jit-playback.c
patching file gcc/jit/libgccjit.h
patching file gcc/machmode.h
patching file gcc/objc/objc-act.c
patching file gcc/objc/objc-act.h
patching file gcc/objc/objc-lang.c
patching file gcc/objc/objc-next-metadata-tags.h
patching file gcc/objc/objc-next-runtime-abi-01.c
patching file gcc/objc/objc-next-runtime-abi-02.c
patching file gcc/objc/objc-runtime-shared-support.c
patching file gcc/objcp/objcp-lang.c
patching file gcc/opts.c
patching file gcc/output.h
patching file gcc/plugin.c
patching file gcc/poly-int.h
patching file gcc/print-tree.c
patching file gcc/stringpool.c
patching file gcc/target.def
patching file gcc/target.h
patching file gcc/targhooks.c
patching file gcc/targhooks.h
patching file gcc/testsuite/g++.dg/abi/aarch64_guard1.C
patching file gcc/testsuite/g++.dg/abi/arm_va_list.C
patching file gcc/testsuite/g++.dg/asan/asan.exp
patching file gcc/testsuite/g++.dg/cpp0x/enum40.C
patching file gcc/testsuite/g++.dg/cpp0x/forw_enum6.C
patching file gcc/testsuite/g++.dg/ext/arm-bf16/bf16-mangle-aarch64-1.C
patching file gcc/testsuite/g++.dg/hwasan/hwasan.exp
patching file gcc/testsuite/g++.dg/modules/bad-mapper-1.C
patching file gcc/testsuite/g++.dg/pch/pch.exp
patching file gcc/testsuite/g++.dg/torture/darwin-cfstring-3.C
patching file gcc/testsuite/g++.dg/ubsan/ubsan.exp
patching file gcc/testsuite/g++.target/aarch64/bitfield-abi-warning-align16-O2-extra.C
patching file gcc/testsuite/g++.target/aarch64/bitfield-abi-warning-align16-O2.C
patching file gcc/testsuite/g++.target/aarch64/bitfield-abi-warning-align32-O2-extra.C
patching file gcc/testsuite/g++.target/aarch64/bitfield-abi-warning-align32-O2.C
patching file gcc/testsuite/g++.target/aarch64/no_unique_address_1.C
patching file gcc/testsuite/g++.target/aarch64/no_unique_address_2.C
patching file gcc/testsuite/g++.target/aarch64/sve/aarch64-sve.exp
patching file gcc/testsuite/g++.target/aarch64/sve/acle/aarch64-sve-acle-asm.exp
patching file gcc/testsuite/g++.target/aarch64/sve/acle/aarch64-sve-acle.exp
patching file gcc/testsuite/g++.target/aarch64/sve2/acle/aarch64-sve2-acle-asm.exp
patching file gcc/testsuite/gcc.dg/Wtrampolines.c
patching file gcc/testsuite/gcc.dg/asan/asan.exp
patching file gcc/testsuite/gcc.dg/builtin-apply2.c
patching file gcc/testsuite/gcc.dg/cwsc1.c
patching file gcc/testsuite/gcc.dg/hwasan/hwasan.exp
patching file gcc/testsuite/gcc.dg/lto/20091013-1_2.c
patching file gcc/testsuite/gcc.dg/pch/pch.exp
patching file gcc/testsuite/gcc.dg/pr26427.c
patching file gcc/testsuite/gcc.dg/pubtypes-2.c
patching file gcc/testsuite/gcc.dg/pubtypes-3.c
patching file gcc/testsuite/gcc.dg/pubtypes-4.c
patching file gcc/testsuite/gcc.dg/stack-check-10.c
patching file gcc/testsuite/gcc.dg/stack-check-5.c
patching file gcc/testsuite/gcc.dg/stack-check-6.c
patching file gcc/testsuite/gcc.dg/stack-check-9.c
patching file gcc/testsuite/gcc.dg/tls/pr78796.c
patching file gcc/testsuite/gcc.dg/torture/darwin-cfstring-3.c
patching file gcc/testsuite/gcc.dg/torture/stackalign/builtin-apply-2.c
patching file gcc/testsuite/gcc.dg/tree-ssa/stdarg-2.c
patching file gcc/testsuite/gcc.dg/tree-ssa/stdarg-4.c
patching file gcc/testsuite/gcc.dg/tree-ssa/stdarg-5.c
patching file gcc/testsuite/gcc.dg/ubsan/ubsan.exp
patching file gcc/testsuite/gcc.target/aarch64/aapcs64/aapcs64.exp
patching file gcc/testsuite/gcc.target/aarch64/aarch64.exp
patching file gcc/testsuite/gcc.target/aarch64/ands_3.c
patching file gcc/testsuite/gcc.target/aarch64/arm_align_max_pwr.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align16-O2-extra.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align16-O2.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align32-O2-extra.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align32-O2.c
patching file gcc/testsuite/gcc.target/aarch64/bitfield-abi-warning-align8-O2.c
patching file gcc/testsuite/gcc.target/aarch64/bti-4.c
patching file gcc/testsuite/gcc.target/aarch64/c-output-template-2.c
patching file gcc/testsuite/gcc.target/aarch64/c-output-template-3.c
patching file gcc/testsuite/gcc.target/aarch64/c-output-template-4.c
patching file gcc/testsuite/gcc.target/aarch64/dbl_mov_immediate_1.c
patching file gcc/testsuite/gcc.target/aarch64/dwarf-cfa-reg.c
patching file gcc/testsuite/gcc.target/aarch64/extend.c
patching file gcc/testsuite/gcc.target/aarch64/fmovld-zero-mem.c
patching file gcc/testsuite/gcc.target/aarch64/fmovld-zero-reg.c
patching file gcc/testsuite/gcc.target/aarch64/inline-lrint_1.c
patching file gcc/testsuite/gcc.target/aarch64/ldp_stp_13.c
patching file gcc/testsuite/gcc.target/aarch64/memset-corner-cases.c
patching file gcc/testsuite/gcc.target/aarch64/no-inline-lrint_1.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_1.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_11.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_12.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_13.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_14.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_15.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_16.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_17.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_18.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_19.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_2.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_20.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_21.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_22.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_23.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_24.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_25.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_26.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_3.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_4.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_5.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_6.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_7.c
patching file gcc/testsuite/gcc.target/aarch64/options_set_8.c
patching file gcc/testsuite/gcc.target/aarch64/pcs_attribute-2.c
patching file gcc/testsuite/gcc.target/aarch64/pr62308.c
patching file gcc/testsuite/gcc.target/aarch64/pr63304_1.c
patching file gcc/testsuite/gcc.target/aarch64/pr70120-2.c
patching file gcc/testsuite/gcc.target/aarch64/pr71727.c
patching file gcc/testsuite/gcc.target/aarch64/pr78255.c
patching file gcc/testsuite/gcc.target/aarch64/pr78561.c
patching file gcc/testsuite/gcc.target/aarch64/pr78733.c
patching file gcc/testsuite/gcc.target/aarch64/pr79041-2.c
patching file gcc/testsuite/gcc.target/aarch64/pr80295.c
patching file gcc/testsuite/gcc.target/aarch64/pr84882.c
patching file gcc/testsuite/gcc.target/aarch64/pr87305.c
patching file gcc/testsuite/gcc.target/aarch64/pr92424-1.c
patching file gcc/testsuite/gcc.target/aarch64/pr92424-2.c
patching file gcc/testsuite/gcc.target/aarch64/pr92424-3.c
patching file gcc/testsuite/gcc.target/aarch64/pr94201.c
patching file gcc/testsuite/gcc.target/aarch64/pr94530.c
patching file gcc/testsuite/gcc.target/aarch64/pr94577.c
patching file gcc/testsuite/gcc.target/aarch64/pr97535.c
patching file gcc/testsuite/gcc.target/aarch64/pr98776.c
patching file gcc/testsuite/gcc.target/aarch64/simd_pcs_attribute-2.c
patching file gcc/testsuite/gcc.target/aarch64/simd_pcs_attribute-3.c
patching file gcc/testsuite/gcc.target/aarch64/simd_pcs_attribute.c
patching file gcc/testsuite/gcc.target/aarch64/stack-check-cfa-1.c
patching file gcc/testsuite/gcc.target/aarch64/stack-check-cfa-2.c
patching file gcc/testsuite/gcc.target/aarch64/stack-check-cfa-3.c
patching file gcc/testsuite/gcc.target/aarch64/stack-check-prologue-17.c
patching file gcc/testsuite/gcc.target/aarch64/stack-check-prologue-18.c
patching file gcc/testsuite/gcc.target/aarch64/stack-protector-1.c
patching file gcc/testsuite/gcc.target/aarch64/stack-protector-2.c
patching file gcc/testsuite/gcc.target/aarch64/stack-protector-3.c
patching file gcc/testsuite/gcc.target/aarch64/stack-protector-4.c
patching file gcc/testsuite/gcc.target/aarch64/stack-protector-8.c
patching file gcc/testsuite/gcc.target/aarch64/sve/aarch64-sve.exp
patching file gcc/testsuite/gcc.target/aarch64/sve/acle/aarch64-sve-acle-asm.exp
patching file gcc/testsuite/gcc.target/aarch64/sve/acle/aarch64-sve-acle.exp
patching file gcc/testsuite/gcc.target/aarch64/sve/acle/general/dupq_2.c
patching file gcc/testsuite/gcc.target/aarch64/sve/acle/general/dupq_4.c
patching file gcc/testsuite/gcc.target/aarch64/sve/acle/general/dupq_6.c
patching file gcc/testsuite/gcc.target/aarch64/sve/pcs/aarch64-sve-pcs.exp
patching file gcc/testsuite/gcc.target/aarch64/sve/pr88847.c
patching file gcc/testsuite/gcc.target/aarch64/sve/revb_2.c
patching file gcc/testsuite/gcc.target/aarch64/sve/revh_2.c
patching file gcc/testsuite/gcc.target/aarch64/sve/revhw_2.c
patching file gcc/testsuite/gcc.target/aarch64/sve/revw_2.c
patching file gcc/testsuite/gcc.target/aarch64/sve/struct_move_1.c
patching file gcc/testsuite/gcc.target/aarch64/sve/struct_move_2.c
patching file gcc/testsuite/gcc.target/aarch64/sve/struct_move_3.c
patching file gcc/testsuite/gcc.target/aarch64/sve2/aarch64-sve2.exp
patching file gcc/testsuite/gcc.target/aarch64/sve2/acle/aarch64-sve2-acle-asm.exp
patching file gcc/testsuite/gcc.target/aarch64/sve2/acle/aarch64-sve2-acle.exp
patching file gcc/testsuite/gcc.target/aarch64/symbol-range-tiny.c
patching file gcc/testsuite/gcc.target/aarch64/target_attr_1.c
patching file gcc/testsuite/gcc.target/aarch64/target_attr_7.c
patching file gcc/testsuite/gcc.target/aarch64/test-framepointer-2.c
patching file gcc/testsuite/gcc.target/aarch64/test-framepointer-3.c
patching file gcc/testsuite/gcc.target/aarch64/test-framepointer-6.c
patching file gcc/testsuite/gcc.target/aarch64/uaddw-3.c
patching file gcc/testsuite/gdc.dg/asan/asan.exp
patching file gcc/testsuite/gdc.dg/ubsan/ubsan.exp
patching file gcc/testsuite/gfortran.dg/asan/asan.exp
patching file gcc/testsuite/gfortran.dg/c_kind_params.f90
patching file gcc/testsuite/gfortran.dg/coarray/caf.exp
patching file gcc/testsuite/gfortran.dg/dg.exp
patching file gcc/testsuite/gfortran.dg/ieee/ieee_10.f90
patching file gcc/testsuite/gfortran.dg/ieee/ieee_9.f90
patching file gcc/testsuite/gfortran.dg/include_2.f90
patching file gcc/testsuite/gfortran.dg/pr95690.f90
patching file gcc/testsuite/gfortran.dg/ubsan/ubsan.exp
patching file gcc/testsuite/lib/asan-dg.exp
patching file gcc/testsuite/lib/atomic-dg.exp
patching file gcc/testsuite/lib/gdc.exp
patching file gcc/testsuite/lib/gfortran.exp
patching file gcc/testsuite/lib/hwasan-dg.exp
patching file gcc/testsuite/lib/obj-c++.exp
patching file gcc/testsuite/lib/scanasm.exp
patching file gcc/testsuite/lib/target-libpath.exp
patching file gcc/testsuite/lib/target-supports.exp
patching file gcc/testsuite/lib/ubsan-dg.exp
patching file gcc/testsuite/obj-c++.dg/gnu-api-2-class-meta.mm
patching file gcc/testsuite/obj-c++.dg/gnu-api-2-class.mm
patching file gcc/testsuite/obj-c++.dg/torture/strings/const-cfstring-4.mm
patching file gcc/testsuite/obj-c++.dg/torture/strings/const-str-10.mm
patching file gcc/testsuite/obj-c++.dg/torture/strings/const-str-11.mm
patching file gcc/testsuite/obj-c++.dg/torture/strings/const-str-9.mm
patching file gcc/testsuite/objc.dg/gnu-api-2-class-meta.m
patching file gcc/testsuite/objc.dg/gnu-api-2-class.m
patching file gcc/testsuite/objc.dg/torture/strings/const-cfstring-4.m
patching file gcc/testsuite/objc.dg/torture/strings/const-str-10.m
patching file gcc/testsuite/objc.dg/torture/strings/const-str-11.m
patching file gcc/testsuite/objc.dg/torture/strings/const-str-9.m
patching file gcc/toplev.c
patching file gcc/tree-cfg.c
patching file gcc/tree-core.h
patching file gcc/tree-nested.c
patching file gcc/tree.c
patching file gcc/tree.h
patching file gcc/value-range.h
patching file gcc/varasm.c
patching file gcc/vec.h
patching file gcc/wide-int.h
patching file gotools/Makefile.in
patching file intl/Makefile.in
patching file intl/configure
patching file intl/configure.ac
patching file libatomic/Makefile.am
patching file libatomic/Makefile.in
patching file libatomic/configure
patching file libatomic/configure.ac
patching file libatomic/testsuite/Makefile.in
patching file libatomic/testsuite/lib/libatomic.exp
patching file libbacktrace/Makefile.am
patching file libbacktrace/Makefile.in
patching file libbacktrace/backtrace.c
patching file libbacktrace/configure
patching file libbacktrace/configure.ac
patching file libbacktrace/simple.c
patching file libcc1/configure
patching file libcody/Makefile.in
patching file libcody/configure
patching file libcody/configure.ac
patching file libcody/netclient.cc
patching file libcpp/configure
patching file libcpp/configure.ac
patching file libcpp/include/cpplib.h
patching file libcpp/include/line-map.h
patching file libcpp/init.c
patching file libcpp/macro.c
patching file libdecnumber/configure
patching file libdecnumber/configure.ac
patching file libffi/Makefile.am
patching file libffi/Makefile.in
patching file libffi/configure
patching file libffi/configure.ac
patching file libffi/testsuite/lib/libffi.exp
patching file libgcc/config.host
patching file libgcc/config/aarch64/lse.S
patching file libgcc/config/aarch64/sfp-machine.h
patching file libgcc/config/t-darwin
patching file libgcc/config/t-slibgcc-darwin
patching file libgcc/libgcc-std.ver.in
patching file libgcc/libgcc2.h
patching file libgfortran/Makefile.am
patching file libgfortran/Makefile.in
patching file libgfortran/configure
patching file libgfortran/configure.ac
patching file libgfortran/configure.host
patching file libgfortran/ieee/ieee_arithmetic.F90
patching file libgfortran/ieee/ieee_helper.c
patching file libgfortran/intrinsics/date_and_time.c
patching file libgfortran/intrinsics/time_1.h
patching file libgfortran/io/file_pos.c
patching file libgfortran/io/format.c
patching file libgfortran/io/list_read.c
patching file libgfortran/io/read.c
patching file libgfortran/io/write.c
patching file libgfortran/kinds-override.h
patching file libgfortran/libgfortran.h
patching file libgfortran/libgfortran.spec.in
patching file libgfortran/mk-kinds-h.sh
patching file libgfortran/runtime/backtrace.c
patching file libgfortran/runtime/environ.c
patching file libgfortran/runtime/error.c
patching file libgfortran/runtime/string.c
patching file libgo/configure
patching file libgo/configure.ac
patching file libgomp/Makefile.am
patching file libgomp/Makefile.in
patching file libgomp/configure
patching file libgomp/configure.ac
patching file libgomp/env.c
patching file libiberty/configure
patching file libiberty/configure.ac
patching file libitm/Makefile.am
patching file libitm/Makefile.in
patching file libitm/config/aarch64/sjlj.S
patching file libitm/configure
patching file libitm/configure.ac
patching file libitm/configure.tgt
patching file libitm/testsuite/lib/libitm.exp
patching file libitm/testsuite/libitm.c++/c++.exp
patching file libobjc/configure
patching file libobjc/configure.ac
patching file liboffloadmic/configure
patching file liboffloadmic/plugin/Makefile.in
patching file liboffloadmic/plugin/aclocal.m4
patching file liboffloadmic/plugin/configure
patching file libphobos/configure
patching file libphobos/configure.ac
patching file libphobos/configure.tgt
patching file libphobos/libdruntime/Makefile.am
patching file libphobos/libdruntime/Makefile.in
patching file libphobos/libdruntime/config/aarch64/switchcontext.S
patching file libphobos/libdruntime/config/arm/switchcontext.S
patching file libphobos/libdruntime/core/thread/fiber.d
patching file libphobos/src/Makefile.am
patching file libphobos/src/Makefile.in
patching file libphobos/testsuite/lib/libphobos.exp
patching file libphobos/testsuite/testsuite_flags.in
patching file libquadmath/Makefile.am
patching file libquadmath/Makefile.in
patching file libquadmath/configure
patching file libquadmath/configure.ac
patching file libsanitizer/asan/Makefile.am
patching file libsanitizer/asan/Makefile.in
patching file libsanitizer/configure
patching file libsanitizer/configure.ac
patching file libsanitizer/hwasan/Makefile.am
patching file libsanitizer/hwasan/Makefile.in
patching file libsanitizer/lsan/Makefile.am
patching file libsanitizer/lsan/Makefile.in
patching file libsanitizer/tsan/Makefile.am
patching file libsanitizer/tsan/Makefile.in
patching file libsanitizer/ubsan/Makefile.am
patching file libsanitizer/ubsan/Makefile.in
patching file libssp/Makefile.am
patching file libssp/Makefile.in
patching file libssp/configure
patching file libssp/configure.ac
patching file libstdc++-v3/config/os/bsd/darwin/os_defines.h
patching file libstdc++-v3/configure
patching file libstdc++-v3/configure.ac
patching file libstdc++-v3/configure.host
patching file libstdc++-v3/src/Makefile.am
patching file libstdc++-v3/src/Makefile.in
patching file libtool.m4
patching file libvtv/configure
patching file libvtv/configure.ac
patching file lto-plugin/Makefile.in
patching file lto-plugin/configure
patching file lto-plugin/configure.ac
patching file zlib/Makefile.in
patching file zlib/configure
patching file zlib/configure.ac
patching file README.md
patching file gcc/config/aarch64/darwin.h
patching file gcc/config/aarch64/darwinpcs.md
patching file gcc/config/aarch64/host-aarch64-darwin.c
patching file gcc/config/aarch64/t-aarch64-darwin
patching file gcc/config/aarch64/x-darwin
patching file gcc/cumulative-args.h
patching file gcc/testsuite/c-c++-common/has-feature-common.c
patching file gcc/testsuite/c-c++-common/has-feature-pedantic.c
patching file gcc/testsuite/g++.dg/cpp0x/elab-enum-base.C
patching file gcc/testsuite/g++.dg/cpp0x/pr106435-b.cc
patching file gcc/testsuite/g++.dg/cpp0x/pr106435.C
patching file gcc/testsuite/g++.dg/cpp0x/pr106435.h
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-1.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-2.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-3.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-4.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-5.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-6.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-7.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-8.C
patching file gcc/testsuite/g++.dg/ext/attr-unavailable-9.C
patching file gcc/testsuite/g++.dg/ext/has-feature.C
patching file gcc/testsuite/g++.dg/ext/has-feature2.C
patching file gcc/testsuite/g++.target/aarch64/float128-darwin-1.C
patching file gcc/testsuite/gcc.dg/asan/has-feature-asan.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-1.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-2.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-3.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-4.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-5.c
patching file gcc/testsuite/gcc.dg/attr-unavailable-6.c
patching file gcc/testsuite/gcc.dg/has-feature.c
patching file gcc/testsuite/gcc.dg/heap-trampoline-1.c
patching file gcc/testsuite/gcc.dg/ubsan/has-feature-ubsan.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/aarch64-darwin.exp
patching file gcc/testsuite/gcc.target/aarch64/darwin/complex-in-regs.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d1.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-00.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-01.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-02.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-03.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d2-04.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d3.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/darwinpcs-d4.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/float128-00.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/float128-01.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/float128-02.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/homogeneous-aggr.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/k+r-00.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/tu-accesses-0.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/variadic-00.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/variadic-01.c
patching file gcc/testsuite/gcc.target/aarch64/darwin/variadic-02.c
patching file gcc/testsuite/gfortran.dg/c_char_tests_3.f90
patching file gcc/testsuite/gfortran.dg/c_char_tests_3_c.c
patching file gcc/testsuite/gfortran.dg/c_char_tests_4.f90
patching file gcc/testsuite/gfortran.dg/c_char_tests_5.f90
patching file gcc/testsuite/gfortran.dg/date_and_time_1.f90
patching file gcc/testsuite/gfortran.dg/ieee/signaling_1.f90
patching file gcc/testsuite/gfortran.dg/ieee/signaling_1_c.c
patching file gcc/testsuite/gfortran.dg/ieee/signaling_2.f90
patching file gcc/testsuite/gfortran.dg/ieee/signaling_2_c.c
patching file gcc/testsuite/gfortran.dg/ieee/signaling_3.f90
patching file gcc/testsuite/gfortran.dg/iostat_5.f90
patching file gcc/testsuite/gfortran.dg/pr98076.f90
patching file gcc/testsuite/obj-c++.dg/attributes/method-unavailable-1.mm
patching file gcc/testsuite/obj-c++.dg/attributes/method-unavailable-2.mm
patching file gcc/testsuite/obj-c++.dg/attributes/method-unavailable-3.mm
patching file gcc/testsuite/obj-c++.dg/has-feature.mm
patching file gcc/testsuite/obj-c++.dg/property/at-property-unavailable-1.mm
patching file gcc/testsuite/obj-c++.dg/property/at-property-unavailable-2.mm
patching file gcc/testsuite/obj-c++.dg/property/dotsyntax-unavailable-1.mm
patching file gcc/testsuite/objc.dg/attributes/method-unavailable-1.m
patching file gcc/testsuite/objc.dg/attributes/method-unavailable-2.m
patching file gcc/testsuite/objc.dg/attributes/method-unavailable-3.m
patching file gcc/testsuite/objc.dg/has-feature.m
patching file gcc/testsuite/objc.dg/property/at-property-unavailable-1.m
patching file gcc/testsuite/objc.dg/property/at-property-unavailable-2.m
patching file gcc/testsuite/objc.dg/property/dotsyntax-unavailable-1.m
patching file libgcc/config/aarch64/heap-trampoline.c
patching file libgcc/config/aarch64/t-darwin
patching file libgcc/config/aarch64/t-heap-trampoline
patching file libgcc/config/i386/heap-trampoline.c
patching file libgcc/config/i386/t-heap-trampoline
patching file libgcc/config/t-darwin-min-11
patching file libgcc/config/t-darwin-rpath
patching file libgfortran/config/fpu-aarch64.h
patching file libgfortran/ieee/issignaling_fallback.h
applying patch /nix/store/bjrbks6mdbdvws4whg92c9zd2hbgasd1-libgcc-aarch64-darwin-detection.patch
patching file libgcc/config.host
Hunk #1 FAILED at 227.
1 out of 1 hunk FAILED -- saving rejects to file libgcc/config.host.rej
patching file libgcc/config/t-darwin-rpath
Hunk #1 FAILED at 2.
1 out of 1 hunk FAILED -- saving rejects to file libgcc/config/t-darwin-rpath.rej
`</pre>
