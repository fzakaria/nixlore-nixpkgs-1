From: "kkflt" <kkflt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvmPackages_19.libllvm with musl
Date: Sun, 02 Mar 2025 01:45:09 +0000
Message-ID: <386278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386278
X-GitHub-Login: kkflt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Try to build llvm with musl
```
{
  nixpkgs.hostPlatform = {
  system = "x86_64-linux";
  config = "x86_64-unknown-linux-musl";
  };
}
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[1318/3752] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/WindowScheduler.cpp.o
[1319/3752] Building AMDGPUGenDAGISel.inc...
FAILED: lib/Target/AMDGPU/AMDGPUGenDAGISel.inc /build/llvm-src-19.1.7/llvm/build/lib/Target/AMDGPU/AMDGPUGenDAGISel.inc 
cd /build/llvm-src-19.1.7/llvm/build && /nix/store/hygbsj8azqr88d8lw9hwdnj3xi51ppc0-llvm-tblgen-19.1.7/bin/llvm-tblgen -gen-dag-isel -I /build/llvm-src-19.1.7/llvm/lib/Target/AMDGPU -I/build/llvm-src-19.1.7/llvm/build/include -I/build/llvm-src-19.1.7/llvm/include -I /build/llvm-src-19.1.7/llvm/lib/Target -omit-comments /build/llvm-src-19.1.7/llvm/lib/Target/AMDGPU/AMDGPU.td --write-if-changed -o lib/Target/AMDGPU/AMDGPUGenDAGISel.inc -d lib/Target/AMDGPU/AMDGPUGenDAGISel.inc.d
[1320/3752] Building AMDGPUGenAsmMatcher.inc...
FAILED: lib/Target/AMDGPU/AMDGPUGenAsmMatcher.inc /build/llvm-src-19.1.7/llvm/build/lib/Target/AMDGPU/AMDGPUGenAsmMatcher.inc 
cd /build/llvm-src-19.1.7/llvm/build && /nix/store/hygbsj8azqr88d8lw9hwdnj3xi51ppc0-llvm-tblgen-19.1.7/bin/llvm-tblgen -gen-asm-matcher -I /build/llvm-src-19.1.7/llvm/lib/Target/AMDGPU -I/build/llvm-src-19.1.7/llvm/build/include -I/build/llvm-src-19.1.7/llvm/include -I /build/llvm-src-19.1.7/llvm/lib/Target /build/llvm-src-19.1.7/llvm/lib/Target/AMDGPU/AMDGPU.td --write-if-changed -o lib/Target/AMDGPU/AMDGPUGenAsmMatcher.inc -d lib/Target/AMDGPU/AMDGPUGenAsmMatcher.inc.d
[1321/3752] Building CXX object lib/Transforms/Coroutines/CMakeFiles/LLVMCoroutines.dir/CoroSplit.cpp.o
[1322/3752] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/LiveDebugValues/VarLocBasedImpl.cpp.o
[1323/3752] Building AMDGPUGenDisassemblerTables.inc...
FAILED: lib/Target/AMDGPU/AMDGPUGenDisassemblerTables.inc /build/llvm-src-19.1.7/llvm/build/lib/Target/AMDGPU/AMDGPUGenDisassemblerTables.inc 
cd /build/llvm-src-19.1.7/llvm/build && /nix/store/hygbsj8azqr88d8lw9hwdnj3xi51ppc0-llvm-tblgen-19.1.7/bin/llvm-tblgen -gen-disassembler -I /build/llvm-src-19.1.7/llvm/lib/Target/AMDGPU -I/build/llvm-src-19.1.7/llvm/build/include -I/build/llvm-src-19.1.7/llvm/include -I /build/llvm-src-19.1.7/llvm/lib/Target /build/llvm-src-19.1.7/llvm/lib/Target/AMDGPU/AMDGPU.td --write-if-changed -o lib/Target/AMDGPU/AMDGPUGenDisassemblerTables.inc -d lib/Target/AMDGPU/AMDGPUGenDisassemblerTables.inc.d
[1324/3752] Building CXX object lib/Transforms/Coroutines/CMakeFiles/LLVMCoroutines.dir/CoroFrame.cpp.o
[1325/3752] Building AMDGPUGenCallingConv.inc...
[1326/3752] Building AMDGPUGenMCPseudoLowering.inc...
[1327/3752] Building AMDGPUGenMCCodeEmitter.inc...
[1328/3752] Building AMDGPUGenPostLegalizeGICombiner.inc...
[1329/3752] Building AMDGPUGenPreLegalizeGICombiner.inc...
[1330/3752] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/LiveDebugValues/InstrRefBasedImpl.cpp.o
[1331/3752] Building AMDGPUGenRegBankGICombiner.inc...
[1332/3752] Building AMDGPUGenAsmWriter.inc...
[1333/3752] Building AMDGPUGenGlobalISel.inc...
[1334/3752] Building AMDGPUGenInstrInfo.inc...
ninja: build stopped: subcommand failed.
```

### Additional context

Again, this build failure occurs when using musl libc

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/5fy7sqf7zpi84wy2nbq3ijwlih085psh-stdenv-linux
copying path '/nix/store/5fy7sqf7zpi84wy2nbq3ijwlih085psh-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250227.6313551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/mipgp0fr3zlcihi4x7xb67v47yfxwcwh-source`


### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/386278
