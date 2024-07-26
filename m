From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.mesa
Date: Fri, 26 Jul 2024 02:56:33 +0000
Message-ID: <330057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330057
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsLLVM.mesa` (works best in the [Nixpkgs LLVM WS project](https://github.com/RossComputerGuy/nixpkgs-llvm-ws))

### Build log

https://github.com/RossComputerGuy/nixpkgs-llvm-ws/runs/27943668454
https://github.com/RossComputerGuy/nixpkgs-llvm-ws/runs/27943669465
```
[662/4113] Linking target src/intel/compiler/intel_clc
FAILED: src/intel/compiler/intel_clc
aarch64-unknown-linux-gnu-clang++  -o src/intel/compiler/intel_clc src/intel/compiler/intel_clc.p/intel_clc.c.o src/intel/compiler/intel_clc.p/brw_kernel.c.o src/intel/compiler/intel_clc.p/elk_elk_nir_options.c.o -Wl,--as-needed -Wl,--no-undefined -Wl,--start-group src/intel/common/libintel_common.a src/intel/isl/libisl.a src/intel/isl/libisl_per_hw_ver40.a src/util/libmesa_util.a src/util/libmesa_util_sse41.a src/util/blake3/libblake3.a src/c11/impl/libmesa_util_c11.a src/intel/dev/libintel_dev.a src/intel/isl/libisl_per_hw_ver50.a src/intel/isl/libisl_per_hw_ver60.a src/intel/isl/libisl_per_hw_ver70.a src/intel/isl/libisl_per_hw_ver75.a src/intel/isl/libisl_per_hw_ver80.a src/intel/isl/libisl_per_hw_ver90.a src/intel/isl/libisl_per_hw_ver110.a src/intel/isl/libisl_per_hw_ver120.a src/intel/isl/libisl_per_hw_ver125.a src/intel/isl/libisl_per_hw_ver200.a src/intel/isl/libisl_tiled_memcpy.a src/compiler/nir/libnir.a src/compiler/libcompiler.a src/compiler/spirv/libvtn.a src/compiler/clc/liblibmesaclc.a src/intel/compiler/libintel_compiler.a -Wl,--build-id=sha1 /nix/store/2w14qrlww85wr3k22jrgvqw7s5vnc7vz-zlib-aarch64-unknown-linux-gnu-1.3.1/lib/libz.so -pthread -lm /nix/store/4h4qb1k5zw9bf85dk04hhwfls78i7h0y-zstd-aarch64-unknown-linux-gnu-1.5.6/lib/libzstd.so /nix/store/1bhyb3dvm90p5qs4x367hbjp6xd50q6q-libunwind-aarch64-unknown-linux-gnu-1.8.1/lib/libunwind.so -fPIC /nix/store/7izql3d8s8z0814rr71wjp5m686hmlxf-libdrm-aarch64-unknown-linux-gnu-2.4.121/lib/libdrm.so /nix/store/lf25mknix4g8m357l1xq9lsirw7dmnif-clang-aarch64-unknown-linux-gnu-17.0.6-lib/lib/libclang-cpp.so -L/nix/store/pmbyc5abgd12iq9iyaxg1yjsclldz334-llvm-aarch64-unknown-linux-gnu-17.0.6-lib/lib -lLLVM-17 /nix/store/8by1pi58fk512z5kf0z5jg2ka9nkpqpz-SPIRV-LLVM-Translator-aarch64-unknown-linux-gnu-17.0.0/lib/libLLVMSPIRVLib.so /nix/store/nn5fdgyddrymj5hzbfqpfdw10mjh5bd8-glslang-14.2.0/lib/libSPIRV-Tools-opt.a /nix/store/nn5fdgyddrymj5hzbfqpfdw10mjh5bd8-glslang-14.2.0/lib/libSPIRV-Tools.a /nix/store/nn5fdgyddrymj5hzbfqpfdw10mjh5bd8-glslang-14.2.0/lib/libSPIRV-Tools-link.a -Wl,--end-group
aarch64-unknown-linux-gnu-ld: error: undefined symbol: std::basic_ostream<char, std::char_traits<char>>& std::__ostream_insert<char, std::char_traits<char>>(std::basic_ostream<char, std::char_traits<char>>&, char const*, long)
>>> referenced by timer.cpp.o:(spvtools::utils::PrintTimerDescription(std::ostream*, bool)) in archive /nix/store/nn5fdgyddrymj5hzbfqpfdw10mjh5bd8-glslang-14.2.0/lib/libSPIRV-Tools.a
>>> referenced by timer.cpp.o:(spvtools::utils::PrintTimerDescription(std::ostream*, bool)) in archive /nix/store/nn5fdgyddrymj5hzbfqpfdw10mjh5bd8-glslang-14.2.0/lib/libSPIRV-Tools.a
>>> referenced by timer.cpp.o:(spvtools::utils::PrintTimerDescription(std::ostream*, bool)) in archive /nix/store/nn5fdgyddrymj5hzbfqpfdw10mjh5bd8-glslang-14.2.0/lib/libSPIRV-Tools.a
>>> referenced 3698 more times
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@vcunat @primeos

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330057
