From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: codon
Date: Sat, 18 Jan 2025 21:59:54 +0000
Message-ID: <374894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374894
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix-shell -p codon`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://github.com/NixOS/hydra/issues/901

### Relevant log output

```console
error: builder for '/nix/store/mm2fss3ygcpbl85zcvny94px15qys69n-codon-llvm-unstable-2022-09-23.drv' failed with exit code 1;
       last 25 log lines:
       > [350/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCTargetOptionsCommandFlags.cpp.o
       > [351/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCSPIRVStreamer.cpp.o
       > [352/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCSymbol.cpp.o
       > [353/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCXCOFFObjectTargetWriter.cpp.o
       > [354/3291] Linking CXX executable bin/llvm-tblgen
       > [355/3291] Building Attributes.inc...
       > FAILED: include/llvm/IR/Attributes.inc /build/source/build/include/llvm/IR/Attributes.inc
       > cd /build/source/build && /build/source/build/bin/llvm-tblgen -gen-attrs -I /build/source/llvm/include/llvm/IR -I/build/source/build/include -I/build/source/llvm/include /build/source/llvm/include/llvm/IR/Attributes.td --write-if-changed -o include/llvm/IR/Attributes.inc -d include/llvm/IR/Attributes.inc.d
       > /build/source/build/bin/llvm-tblgen: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
       > [356/3291] Linking CXX static library lib/libLLVMDebugInfoCodeView.a
       > [357/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCPseudoProbe.cpp.o
       > [358/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/StringTableBuilder.cpp.o
       > [359/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/SubtargetFeature.cpp.o
       > [360/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/TargetRegistry.cpp.o
       > [361/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/SPIRVObjectWriter.cpp.o
       > [362/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCWasmStreamer.cpp.o
       > [363/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCXCOFFStreamer.cpp.o
       > [364/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCWinCOFFStreamer.cpp.o
       > [365/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCStreamer.cpp.o
       > [366/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCWin64EH.cpp.o
       > [367/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MachObjectWriter.cpp.o
       > [368/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/XCOFFObjectWriter.cpp.o
       > [369/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/WinCOFFObjectWriter.cpp.o
       > [370/3291] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/WasmObjectWriter.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/mm2fss3ygcpbl85zcvny94px15qys69n-codon-llvm-unstable-2022-09-23.drv'.
error: 1 dependencies of derivation '/nix/store/lrygd29h6h8vj3ljrl3fqg82j2xcv01d-codon-0.16.1.drv' failed to build
```

### Additional context

looks related to: https://github.com/NixOS/nixpkgs/issues/215260

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 24.11 (Vicuna), 24.11.713159.9c6b49aeac36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@ Nobody :(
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
GitHub: https://github.com/NixOS/nixpkgs/issues/374894
