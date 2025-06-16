From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: use the addr2line from nix
Date: Mon, 16 Jun 2025 12:36:40 +0000
Message-ID: <417110.c2976496162@nixpkgs.nixlore.dev>
In-Reply-To: <417110@nixpkgs.nixlore.dev>
References: <417110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417110#issuecomment-2976496162
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417110 --package python3Packages.torch.tests`
Commit: `c862093d0de5e1066c80110927fc9aa925b2cbc6`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.tester-compileRocm
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.tester-rocmAvailable

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.tester-cudaAvailable

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- python3Packages.torch.tests.compileCpu

  :white_check_mark: 2 packages built:

- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python3Packages.torch.tests.compileCpu

  :white_check_mark: 2 packages built:

- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu

---

Error logs: `x86_64-darwin`

python3Packages.torch.tests.compileCpu
<pre>
Command:
clang++ /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld1/3d/c3da4yhgrqqwgicv5xl5675lcht5rzlfnhsseq7hxahzkgj2wywz.cpp -D TORCH_INDUCTOR_CPP_WRAPPER -D STANDALONE_TORCH_HEADER -D C10_USING_CUSTOM_GENERATED_MACROS -shared -fPIC -undefined dynamic_lookup -O3 -DNDEBUG -fno-trapping-math -funsafe-math-optimizations -ffinite-math-only -fno-signed-zeros -fno-math-errno -fexcess-precision=fast -fno-finite-math-only -fno-unsafe-math-optimizations -ffp-contract=off -Wall -std=c++17 -Wno-unused-variable -Wno-unknown-pragmas -Xclang -fopenmp -I/nix/store/g13l84j8gn1fdhl3pzkg2r9ip9jz1hhd-python3-3.12.10/include/python3.12 -I/nix/store/yfcw4mxjqagfbdb6l9hmigc9hg5mhzw7-python3-3.12.10-env/lib/python3.12/site-packages/torch/include -I/nix/store/yfcw4mxjqagfbdb6l9hmigc9hg5mhzw7-python3-3.12.10-env/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -D_GLIBCXX_USE_CXX11_ABI=0 -L/nix/store/g13l84j8gn1fdhl3pzkg2r9ip9jz1hhd-python3-3.12.10/lib -L/nix/store/yfcw4mxjqagfbdb6l9hmigc9hg5mhzw7-python3-3.12.10-env/lib/python3.12/site-packages/torch/lib -o /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld1/3d/c3da4yhgrqqwgicv5xl5675lcht5rzlfnhsseq7hxahzkgj2wywz.so

Output:
In file included from /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld1/3d/c3da4yhgrqqwgicv5xl5675lcht5rzlfnhsseq7hxahzkgj2wywz.cpp:2:
/private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld1/pi/cpicxudqmdsjh5cm4klbtbrvy2cxwr7whxl3md2zzdjdf3orvfdf.h:11:10: fatal error: 'omp.h' file not found
   11 | #include <omp.h>
      |          ^~~~~~~
1 error generated.

OpenMP support not found. Please try one of the following solutions:
(1) Set the `CXX` environment variable to a compiler other than Apple clang++/g++ that has builtin OpenMP support;
(2) install OpenMP via conda: `conda install llvm-openmp`;
(3) install libomp via brew: `brew install libomp`;
(4) manually setup OpenMP and set the `OMP_PREFIX` environment variable to point to a path with `include/omp.h` under it.

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
</pre>

---

Error logs: `aarch64-darwin`

python3Packages.torch.tests.compileCpu
<pre>
Command:
clang++ /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld1/2j/c2jjpvwf5quh6vllk22toapplc6rtc2rvsnmi7bkzxn6tsddteat.cpp -D TORCH_INDUCTOR_CPP_WRAPPER -D STANDALONE_TORCH_HEADER -D C10_USING_CUSTOM_GENERATED_MACROS -D CPU_CAPABILITY_NEON -D AT_BUILD_ARM_VEC256_WITH_SLEEF -shared -fPIC -undefined dynamic_lookup -O3 -DNDEBUG -fno-trapping-math -funsafe-math-optimizations -ffinite-math-only -fno-signed-zeros -fno-math-errno -fexcess-precision=fast -fno-finite-math-only -fno-unsafe-math-optimizations -ffp-contract=off -Wall -std=c++17 -Wno-unused-variable -Wno-unknown-pragmas -Xclang -fopenmp -I/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/include/python3.12 -I/nix/store/p4148gj5nvvi438akhyvj0j2n9xinbgk-python3-3.12.10-env/lib/python3.12/site-packages/torch/include -I/nix/store/p4148gj5nvvi438akhyvj0j2n9xinbgk-python3-3.12.10-env/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -D_GLIBCXX_USE_CXX11_ABI=0 -L/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib -L/nix/store/p4148gj5nvvi438akhyvj0j2n9xinbgk-python3-3.12.10-env/lib/python3.12/site-packages/torch/lib -o /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld1/2j/c2jjpvwf5quh6vllk22toapplc6rtc2rvsnmi7bkzxn6tsddteat.so

Output:
In file included from /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld1/2j/c2jjpvwf5quh6vllk22toapplc6rtc2rvsnmi7bkzxn6tsddteat.cpp:2:
/private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld1/pi/cpicxudqmdsjh5cm4klbtbrvy2cxwr7whxl3md2zzdjdf3orvfdf.h:11:10: fatal error: 'omp.h' file not found
   11 | #include <omp.h>
      |          ^~~~~~~
1 error generated.

OpenMP support not found. Please try one of the following solutions:
(1) Set the `CXX` environment variable to a compiler other than Apple clang++/g++ that has builtin OpenMP support;
(2) install OpenMP via conda: `conda install llvm-openmp`;
(3) install libomp via brew: `brew install libomp`;
(4) manually setup OpenMP and set the `OMP_PREFIX` environment variable to point to a path with `include/omp.h` under it.

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
</pre>
