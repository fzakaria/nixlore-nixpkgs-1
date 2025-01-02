From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python312Packages.torch` on `x86_64-darwin`
Date: Thu, 02 Jan 2025 16:52:45 +0000
Message-ID: <370298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `python312Packages.torch` on `x86_64-darwin`

## Build log

Build Log
```
FAILED: third_party/fbgemm/CMakeFiles/fbgemm_generic.dir/src/FbgemmI8Spmdm.cc.o 
/nix/store/p7ck87mq20ngn4rv8w52imx4c80qj801-clang-wrapper-19.1.5/bin/clang++ -DFBGEMM_STATIC -I/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/cpuinfo/include -I/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/third_party/asmjit/src -I/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/include -I/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm -isystem /tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/protobuf/src -isystem /tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/XNNPACK/include -fvisibility-inlines-hidden -DUSE_PTHREADPOOL -Wall -Wextra -Werror -Wno-deprecated-declarations -Wimplicit-fallthrough -O3 -DNDEBUG -std=c++17 -isysroot /nix/store/22c3000qkdywkrd6gcrxgawl7awdm9sh-apple-sdk-13.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -fPIC -fvisibility=hidden -MD -MT third_party/fbgemm/CMakeFiles/fbgemm_generic.dir/src/FbgemmI8Spmdm.cc.o -MF third_party/fbgemm/CMakeFiles/fbgemm_generic.dir/src/FbgemmI8Spmdm.cc.o.d -o third_party/fbgemm/CMakeFiles/fbgemm_generic.dir/src/FbgemmI8Spmdm.cc.o -c /tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:86:32: error: variable length arrays in C++ are a Clang extension [-Werror,-Wvla-cxx-extension]
   86 |   alignas(64) uint8_t A_buffer[K * 32];
      |                                ^~~~~~
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:86:32: note: read of non-const variable 'K' is not allowed in a constant expression
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:61:7: note: declared here
   61 |   int K = NumOfRows();
      |       ^
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:87:32: error: variable length arrays in C++ are a Clang extension [-Werror,-Wvla-cxx-extension]
   87 |   alignas(64) int32_t C_buffer[N * 32];
      |                                ^~~~~~
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:87:32: note: read of non-const variable 'N' is not allowed in a constant expression
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:62:7: note: declared here
   62 |   int N = block.col_size;
      |       ^
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:103:20: error: variable length arrays in C++ are a Clang extension [-Werror,-Wvla-cxx-extension]
  103 |     int32_t C_temp[block.row_size];
      |                    ^~~~~~~~~~~~~~
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:103:20: note: function parameter 'block' with unknown value cannot be used in a constant expression
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:55:25: note: declared here
   55 |     const block_type_t& block,
      |                         ^
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:188:41: error: variable length arrays in C++ are a Clang extension [-Werror,-Wvla-cxx-extension]
  188 |       alignas(64) uint8_t A_temp_buffer[K * 32];
      |                                         ^~~~~~
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:188:41: note: read of non-const variable 'K' is not allowed in a constant expression
/tmp/nix-build-python3.12-torch-2.5.1.drv-1/pytorch/third_party/fbgemm/src/FbgemmI8Spmdm.cc:61:7: note: declared here
   61 |   int K = NumOfRows();
      |       ^
4 errors generated.
[529/7611] Building CXX object third_party/fbgemm/CMakeFiles/fbgemm_generic.dir/src/EmbeddingSpMDM.cc.ooS8S32ACC32.cc.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel

```
Full logs: https://paste.glepage.com/raw/sloth-ant-rat

## Additional context

## Metadata

## Notify maintainers

cc @teh @thoughtpolice @tscholak

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370298
