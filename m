From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsCross.aarch64-multiplatform.bpftools` on staging/staging-next
Date: Fri, 20 Dec 2024 16:04:15 +0000
Message-ID: <366859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366859
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. staging (or staging-next with the 6e40f855105b0c458eeef2d64db6d21ae7fc2ccf)
2. build `pkgsCross.aarch64-multiplatform.bpftools`

## Build log

Build Log
```
% nix-build . --no-out-link --fallback -A pkgsCross.aarch64-multiplatform.bpftools
this derivation will be built:
  /nix/store/n66zbycykwgpxndlx3ahqlikyjg3vggz-bpftools-aarch64-unknown-linux-gnu-6.12.drv
building '/nix/store/n66zbycykwgpxndlx3ahqlikyjg3vggz-bpftools-aarch64-unknown-linux-gnu-6.12.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/r38bz8v56dxsylmzchi61zvm63nbn42s-linux-6.12.tar.xz
0source root is linux-6.12
setting SOURCE_DATE_EPOCH to timestamp 1731881708 of file "linux-6.12/virt/lib/irqbypass.c"
Running phase: patchPhase
applying patch /nix/store/64hqs37pqw2lrijgi2v3rq8dv48nfrcv-include-asm-types-for-ppc64le.patch
patching file tools/include/uapi/linux/types.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in scripts/bpf_doc.py
scripts/bpf_doc.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4n3jizgnqzg0mfha2bngx5shj2cdzlqj-python3-3.12.8/bin/python3"
substituteStream() in derivation bpftools-aarch64-unknown-linux-gnu-6.12: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file './bpftool/Makefile')
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/ajp164bdsf15yqh1mzkg49ifsxrxfyk9-bash-5.2p37/bin/bash bpftool bpf_asm bpf_dbg

Auto-detecting system features:
...                                  libbfd: [ on  ]

  DESCEND bpftool

Auto-detecting system features:
...                         clang-bpf-co-re: [ OFF ]
...                                    llvm: [ OFF ]
...                                  libcap: [ OFF ]
...                                  libbfd: [ on  ]

  MKDIR   /build/linux-6.12/tools/bpf/bpftool/libbpf/
  GEN     /build/linux-6.12/tools/bpf/bpftool/libbpf/bpf_helper_defs.h
make[3]: gcc: No such file or directory
make[3]: *** [Makefile:47: /build/linux-6.12/tools/bpf/bpftool/libbpf/staticobjs/fixdep] Error 127
make[2]: *** [Makefile:163: /build/linux-6.12/tools/bpf/bpftool/libbpf/staticobjs/libbpf-in.o] Error 2
make[1]: *** [Makefile:46: /build/linux-6.12/tools/bpf/bpftool/libbpf/libbpf.a] Error 2
make: *** [Makefile:113: bpftool] Error 2
```
## Additional context
Reverting the cccce2ac65ddb46369517fe568973570f0ea3e24 fixes the build failure.
Not broken on master.
The package also doesn't build on native riscv64-linux, but with different error. The same fix is working.
```
bpftools> unpacking source archive /nix/store/r38bz8v56dxsylmzchi61zvm63nbn42s-linux-6.12.tar.xz
bpftools> source root is linux-6.12
bpftools> setting SOURCE_DATE_EPOCH to timestamp 1731881708 of file linux-6.12/virt/lib/irqbypass.c
bpftools> unpackPhase completed in 2 minutes 22 seconds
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
## Metadata

## Notify maintainers

Probably @alyssais

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366859
