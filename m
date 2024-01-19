From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openvino
Date: Fri, 19 Jan 2024 19:27:20 +0000
Message-ID: <282124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282124
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *openvino*

### Build log
```
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/matmul/brgemm_matmul_reorders.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/matmul/brgemm_matmul_utils.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/matmul/jit_uni_sparse_matmul.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/prelu/jit_prelu_backward.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/prelu/jit_prelu_base_kernel.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/prelu/jit_prelu_forward.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/prelu/jit_prelu_reduction_kernel.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/prelu/jit_prelu_utils.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/prelu/jit_uni_prelu_backward_kernel.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/prelu/jit_uni_prelu_forward_kernel.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/rnn/brgemm_cell_common_bwd.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/rnn/brgemm_cell_common_fwd.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/rnn/brgemm_cell_common_reorders.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/rnn/brgemm_cell_common_utils.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/rnn/jit_brgemm_transpose_single_row.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/rnn/jit_diff_weights_peephole.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/rnn/jit_gates_reduction.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/rnn/rnn_brgemm_utils.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/shuffle/jit_uni_shuffle.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/shuffle/jit_uni_shuffle_kernel.cpp.o
[ 18%] Building CXX object src/plugins/intel_cpu/thirdparty/onednn/src/cpu/x64/CMakeFiles/dnnl_cpu_x64.dir/utils/jit_io_helper.cpp.o
[ 18%] Built target dnnl_cpu_x64
make: *** [Makefile:156: all] Error 2
```
### Additional context

Also failing on [Hydra](https://hydra.nixos.org/build/246279025/nixlog/1).
Seems to fail at different parts of the build -- as early as 6% or as late as 18% (that I've seen).

### Notify maintainers

@tfmoraes

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05.20240115.c3e128f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - nixpkgs: `/nix/store/11zbgb8j7wnnccbbjcq0q556h28g7p4r-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282124
