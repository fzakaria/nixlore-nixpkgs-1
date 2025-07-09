From: "enkerewpo" <enkerewpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ecc: failed to cross compile on loongarch64
Date: Wed, 09 Jul 2025 07:52:01 +0000
Message-ID: <423719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423719
X-GitHub-Login: enkerewpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

package `ecc` failed to cross compile to loongarch64 target

### Steps to reproduce
```bash
#!/usr/bin/env bash
set -e

NIXPKGS_PATH="../nixpkgs"
PLATFORM="${1:-loongarch64-linux}"

# loongarch64-linux
# aarch64-multiplatform

PACKAGE="ecc"

echo "===> Testing cross build for $PLATFORM..."

NIX_PATH="nixpkgs=$NIXPKGS_PATH"

nix build -f '<nixpkgs>' "pkgsCross.${PLATFORM}.${PACKAGE}" \
  --show-trace --keep-going --option sandbox true

```
### Expected behaviour

should compile

### Screenshots

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/cxqwf1rbgqpcjdpwxs9zripfp3pa2phg-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
make: Entering directory '/build/source/src'
sh: line 1: llvm-config: command not found
...                        libbfd: [ [31mOFF[m ]
...               clang-bpf-co-re: [ [32mon[m  ]
...                          llvm: [ [32mon[m  ]
...                        libcap: [ [31mOFF[m ]
make: llvm-config: No such file or directory
  MKDIR    /build/source/src/libbpf/
make[1]: Entering directory '/build/source/libbpf/src'
make[1]: pkg-config: No such file or directory
  MKDIR    /build/source/src/libbpf/staticobjs
  CC       /build/source/src/libbpf/staticobjs/bpf.o
  CC       /build/source/src/libbpf/staticobjs/btf.o
  CC       /build/source/src/libbpf/staticobjs/libbpf.o
  CC       /build/source/src/libbpf/staticobjs/libbpf_errno.o
  CC       /build/source/src/libbpf/staticobjs/netlink.o
  CC       /build/source/src/libbpf/staticobjs/nlattr.o
  CC       /build/source/src/libbpf/staticobjs/str_error.o
  CC       /build/source/src/libbpf/staticobjs/libbpf_probes.o
  CC       /build/source/src/libbpf/staticobjs/bpf_prog_linfo.o
  CC       /build/source/src/libbpf/staticobjs/btf_dump.o
  CC       /build/source/src/libbpf/staticobjs/hashmap.o
  CC       /build/source/src/libbpf/staticobjs/ringbuf.o
  CC       /build/source/src/libbpf/staticobjs/strset.o
  CC       /build/source/src/libbpf/staticobjs/linker.o
  CC       /build/source/src/libbpf/staticobjs/gen_loader.o
  CC       /build/source/src/libbpf/staticobjs/relo_core.o
  CC       /build/source/src/libbpf/staticobjs/usdt.o
  AR       /build/source/src/libbpf/libbpf.a
  INSTALL  bpf.h libbpf.h btf.h libbpf_common.h libbpf_legacy.h bpf_helpers.h bpf_helper_defs.h bpf_tracing.h bpf_endian.h bpf_core_read.h skel_internal.h libbpf_version.h usdt.bpf.h
make[1]: Leaving directory '/build/source/libbpf/src'
  MKDIR    /build/source/src/libbpf/include/bpf
  INSTALL  /build/source/src/libbpf/include/bpf/hashmap.h
  INSTALL  /build/source/src/libbpf/include/bpf/nlattr.h
  INSTALL  /build/source/src/libbpf/include/bpf/relo_core.h
  INSTALL  /build/source/src/libbpf/include/bpf/libbpf_internal.h
  CC       btf.o
  CC       btf_dumper.o
  CC       cfg.o
  CC       cgroup.o
  CC       common.o
  CC       feature.o
  CC       gen.o
  CC       iter.o
  CC       jit_disasm.o
  CC       json_writer.o
  CC       link.o
  CC       main.o
  CC       map.o
  CC       map_perf_ring.o
  CC       net.o
  CC       netlink_dumper.o
  CC       perf.o
  CC       prog.o
  CC       struct_ops.o
  CC       tracelog.o
  CC       xlated_dumper.o
  CC       disasm.o
make: llvm-config: No such file or directory
make: llvm-config: No such file or directory
  LINK     bpftool
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.o: in function `disasm_init':
jit_disasm.c:(.text+0x8): undefined reference to `LLVMInitializeAArch64TargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xc): undefined reference to `LLVMInitializeAMDGPUTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x10): undefined reference to `LLVMInitializeARMTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x14): undefined reference to `LLVMInitializeAVRTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x18): undefined reference to `LLVMInitializeBPFTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x1c): undefined reference to `LLVMInitializeHexagonTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x20): undefined reference to `LLVMInitializeLanaiTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x24): undefined reference to `LLVMInitializeLoongArchTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x28): undefined reference to `LLVMInitializeMipsTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x2c): undefined reference to `LLVMInitializeMSP430TargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x30): undefined reference to `LLVMInitializeNVPTXTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x34): undefined reference to `LLVMInitializePowerPCTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x38): undefined reference to `LLVMInitializeRISCVTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x3c): undefined reference to `LLVMInitializeSparcTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x40): undefined reference to `LLVMInitializeSystemZTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x44): undefined reference to `LLVMInitializeVETargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x48): undefined reference to `LLVMInitializeWebAssemblyTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x4c): undefined reference to `LLVMInitializeX86TargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x50): undefined reference to `LLVMInitializeXCoreTargetInfo'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x54): undefined reference to `LLVMInitializeAArch64TargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x58): undefined reference to `LLVMInitializeAMDGPUTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x5c): undefined reference to `LLVMInitializeARMTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x60): undefined reference to `LLVMInitializeAVRTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x64): undefined reference to `LLVMInitializeBPFTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x68): undefined reference to `LLVMInitializeHexagonTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x6c): undefined reference to `LLVMInitializeLanaiTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x70): undefined reference to `LLVMInitializeLoongArchTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x74): undefined reference to `LLVMInitializeMipsTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x78): undefined reference to `LLVMInitializeMSP430TargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x7c): undefined reference to `LLVMInitializeNVPTXTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x80): undefined reference to `LLVMInitializePowerPCTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x84): undefined reference to `LLVMInitializeRISCVTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x88): undefined reference to `LLVMInitializeSparcTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x8c): undefined reference to `LLVMInitializeSystemZTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x90): undefined reference to `LLVMInitializeVETargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x94): undefined reference to `LLVMInitializeWebAssemblyTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x98): undefined reference to `LLVMInitializeX86TargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x9c): undefined reference to `LLVMInitializeXCoreTargetMC'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xa0): undefined reference to `LLVMInitializeAArch64Disassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xa4): undefined reference to `LLVMInitializeAMDGPUDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xa8): undefined reference to `LLVMInitializeARMDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xac): undefined reference to `LLVMInitializeAVRDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xb0): undefined reference to `LLVMInitializeBPFDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xb4): undefined reference to `LLVMInitializeHexagonDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xb8): undefined reference to `LLVMInitializeLanaiDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xbc): undefined reference to `LLVMInitializeLoongArchDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xc0): undefined reference to `LLVMInitializeMipsDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xc4): undefined reference to `LLVMInitializeMSP430Disassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xc8): undefined reference to `LLVMInitializePowerPCDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xcc): undefined reference to `LLVMInitializeRISCVDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xd0): undefined reference to `LLVMInitializeSparcDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xd4): undefined reference to `LLVMInitializeSystemZDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xd8): undefined reference to `LLVMInitializeVEDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xdc): undefined reference to `LLVMInitializeWebAssemblyDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xe0): undefined reference to `LLVMInitializeX86Disassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0xe4): undefined reference to `LLVMInitializeXCoreDisassembler'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.o: in function `disasm_print_insn':
jit_disasm.c:(.text+0x168): undefined reference to `LLVMNormalizeTargetTriple'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x188): undefined reference to `LLVMCreateDisasm'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x194): undefined reference to `LLVMDisposeMessage'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x38c): undefined reference to `LLVMDisasmInstruction'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x558): undefined reference to `LLVMDisposeMessage'
/nix/store/3vmr59j5kdgl5inffwkbwwn5c9hbhvzq-loongarch64-unknown-linux-gnu-binutils-2.44/bin/loongarch64-unknown-linux-gnu-ld: jit_disasm.c:(.text+0x568): undefined reference to `LLVMGetDefaultTargetTriple'
clang: [0;1;31merror: [0m[1mlinker command failed with exit code 1 (use -v to see invocation)[0m
make: *** [Makefile:233: bpftool] Error 1
make: Leaving directory '/build/source/src'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-35-amd64, Debian GNU/Linux, 12 (bookworm), 20240831T094530Z`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/hk6qzjbqrvm6wmdj37pl7k5ip9iypbay-nixpkgs/nixpkgs`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423719
