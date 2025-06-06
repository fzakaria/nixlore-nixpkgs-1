From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch: 2.7.0 -> 2.7.1
Date: Fri, 06 Jun 2025 23:11:07 +0000
Message-ID: <414066.c2951171897@nixpkgs.nixlore.dev>
In-Reply-To: <414066@nixpkgs.nixlore.dev>
References: <414066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414066#issuecomment-2951171897
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414066 --package python3Packages.torch.tests`
Commit: `30ce5ddfa8c3ebc721812486f94dd2db8bcba1f9`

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
clang++ /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld13/c3/cc3zbosyyh42whbat4agpk5q7qqcfjbi3qh4pqu26xn2rzywflrw.cpp -D TORCH_INDUCTOR_CPP_WRAPPER -D STANDALONE_TORCH_HEADER -D C10_USING_CUSTOM_GENERATED_MACROS -shared -fPIC -undefined dynamic_lookup -O3 -DNDEBUG -fno-trapping-math -funsafe-math-optimizations -ffinite-math-only -fno-signed-zeros -fno-math-errno -fexcess-precision=fast -fno-finite-math-only -fno-unsafe-math-optimizations -ffp-contract=off -Wall -std=c++17 -Wno-unused-variable -Wno-unknown-pragmas -Xclang -fopenmp -I/nix/store/g13l84j8gn1fdhl3pzkg2r9ip9jz1hhd-python3-3.12.10/include/python3.12 -I/nix/store/01iafg3lmsnpsd6d8kvpdhdvaa2xhfxz-python3-3.12.10-env/lib/python3.12/site-packages/torch/include -I/nix/store/01iafg3lmsnpsd6d8kvpdhdvaa2xhfxz-python3-3.12.10-env/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -D_GLIBCXX_USE_CXX11_ABI=0 -L/nix/store/g13l84j8gn1fdhl3pzkg2r9ip9jz1hhd-python3-3.12.10/lib -L/nix/store/01iafg3lmsnpsd6d8kvpdhdvaa2xhfxz-python3-3.12.10-env/lib/python3.12/site-packages/torch/lib -o /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld13/c3/cc3zbosyyh42whbat4agpk5q7qqcfjbi3qh4pqu26xn2rzywflrw.so

Output:
In file included from /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld13/c3/cc3zbosyyh42whbat4agpk5q7qqcfjbi3qh4pqu26xn2rzywflrw.cpp:2:
/private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld13/pi/cpicxudqmdsjh5cm4klbtbrvy2cxwr7whxl3md2zzdjdf3orvfdf.h:11:10: fatal error: 'omp.h' file not found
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
clang++ /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld13/yt/cytu6aup6iwwq5vnrxboanbceutf5vjw4c4xkg2brmhjzcsrsozj.cpp -D TORCH_INDUCTOR_CPP_WRAPPER -D STANDALONE_TORCH_HEADER -D C10_USING_CUSTOM_GENERATED_MACROS -D CPU_CAPABILITY_NEON -D AT_BUILD_ARM_VEC256_WITH_SLEEF -shared -fPIC -undefined dynamic_lookup -O3 -DNDEBUG -fno-trapping-math -funsafe-math-optimizations -ffinite-math-only -fno-signed-zeros -fno-math-errno -fexcess-precision=fast -fno-finite-math-only -fno-unsafe-math-optimizations -ffp-contract=off -Wall -std=c++17 -Wno-unused-variable -Wno-unknown-pragmas -Xclang -fopenmp -I/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/include/python3.12 -I/nix/store/9ar2y5v0ia600h656fmkcg8z7150h0qj-python3-3.12.10-env/lib/python3.12/site-packages/torch/include -I/nix/store/9ar2y5v0ia600h656fmkcg8z7150h0qj-python3-3.12.10-env/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -D_GLIBCXX_USE_CXX11_ABI=0 -L/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib -L/nix/store/9ar2y5v0ia600h656fmkcg8z7150h0qj-python3-3.12.10-env/lib/python3.12/site-packages/torch/lib -o /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld13/yt/cytu6aup6iwwq5vnrxboanbceutf5vjw4c4xkg2brmhjzcsrsozj.so

Output:
In file included from /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld13/yt/cytu6aup6iwwq5vnrxboanbceutf5vjw4c4xkg2brmhjzcsrsozj.cpp:2:
/private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld13/pi/cpicxudqmdsjh5cm4klbtbrvy2cxwr7whxl3md2zzdjdf3orvfdf.h:11:10: fatal error: 'omp.h' file not found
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
