From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix cross
Date: Mon, 23 Dec 2024 16:59:41 +0000
Message-ID: <367690.r2520915166@nixpkgs.nixlore.dev>
In-Reply-To: <367690@nixpkgs.nixlore.dev>
References: <367690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367690#pullrequestreview-2520915166
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes cross compilation for aarch64-linux.
Native/cross riscv64-linux is still broken though
```
bpftools> Running phase: unpackPhase
bpftools> unpacking source archive /nix/store/r38bz8v56dxsylmzchi61zvm63nbn42s-linux-6.12.tar.xz
bpftools> source root is linux-6.12
bpftools> setting SOURCE_DATE_EPOCH to timestamp 1731881708 of file linux-6.12/virt/lib/irqbypass.c
bpftools> unpackPhase completed in 35 seconds
bpftools> Running phase: patchPhase
bpftools> applying patch /nix/store/64hqs37pqw2lrijgi2v3rq8dv48nfrcv-include-asm-types-for-ppc64le.patch
bpftools> patching file tools/include/uapi/linux/types.h
bpftools> Running phase: updateAutotoolsGnuConfigScriptsPhase
bpftools> Running phase: configurePhase
bpftools> patching script interpreter paths in scripts/bpf_doc.py
bpftools> scripts/bpf_doc.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/v5s2ygycxdz1lcl3ydjd9s3bdh9d1snj-python3-3.12.8/bin/python3"
bpftools> substituteStream() in derivation bpftools-6.12: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file './bpftool/Makefile')
bpftools> no configure script, doing nothing
bpftools> Running phase: buildPhase
bpftools> build flags: SHELL=/nix/store/6savbdnfxmqyg02l1gsdll26c2n2hzrr-bash-5.2p37/bin/bash bpftool bpf_asm bpf_dbg
bpftools> Auto-detecting system features:
bpftools> ...                                  libbfd: [ on  ]
bpftools>   DESCEND bpftool
bpftools> Auto-detecting system features:
bpftools> ...                         clang-bpf-co-re: [ OFF ]
bpftools> ...                                    llvm: [ OFF ]
bpftools> ...                                  libcap: [ OFF ]
bpftools> ...                                  libbfd: [ on  ]
bpftools>   MKDIR   /build/linux-6.12/tools/bpf/bpftool/libbpf/
bpftools>   GEN     /build/linux-6.12/tools/bpf/bpftool/libbpf/bpf_helper_defs.h
bpftools>   CC      /build/linux-6.12/tools/bpf/bpftool/libbpf/staticobjs/libbpf.o
bpftools> In file included from /build/linux-6.12/tools/include/asm/barrier.h:12,
bpftools>                  from /build/linux-6.12/tools/include/linux/ring_buffer.h:4,
bpftools>                  from libbpf.c:37:
bpftools> /build/linux-6.12/tools/include/asm/../../arch/riscv/include/asm/barrier.h:13:10: fatal error: asm/fence.h: No such file or directory
bpftools>    13 | #include <asm/fence.h>
bpftools>       |          ^~~~~~~~~~~~~
bpftools> compilation terminated.
bpftools> make[3]: *** [/build/linux-6.12/tools/build/Makefile.build:106: /build/linux-6.12/tools/bpf/bpftool/libbpf/staticobjs/libbpf.o] Error 1
bpftools> make[2]: *** [Makefile:164: /build/linux-6.12/tools/bpf/bpftool/libbpf/staticobjs/libbpf-in.o] Error 2
bpftools> make[1]: *** [Makefile:46: /build/linux-6.12/tools/bpf/bpftool/libbpf/libbpf.a] Error 2
bpftools> make: *** [Makefile:113: bpftool] Error 2
```
EDIT: found this: https://lore.kernel.org/lkml/Z0Y_bC42dufBNE4L@ghost/T/

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
