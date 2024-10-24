From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Thu, 24 Oct 2024 11:50:24 +0000
Message-ID: <292459.c2435061963@nixpkgs.nixlore.dev>
In-Reply-To: <292459@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#issuecomment-2435061963
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@de11n @SomeoneSerge Hi guys, I tried to install `dcgm` but build fails on any commit I choose. Commits (commit of current system and latest 24.05) from 24.05 crash with yaml-cpp linking error. Then I tried to build from `f03439c94e7b1eefe69ee376ae26213708e098a2` or latest `nixos-unstable`:

```
-- Found CUDA 10. CUDA10_INCLUDE_DIR=/nix/store/7j1g4ihvgissb8kng2wyinxrq5gykybx-cuda-combined-10/targets/x86_64-linux/include
/nix/store/5nyjv3c38qfv6n3hs6wa4fawz9vz63qv-cudatoolkit-10.2.89/lib/libcublas_static.a
/nix/store/84wqcnbdhfz4cq7i6mqh6f6lb81rrb9g-cudatoolkit-10.2.89-lib/lib/libcudart_static.a
/nix/store/5nyjv3c38qfv6n3hs6wa4fawz9vz63qv-cudatoolkit-10.2.89/lib/libculibos.a
/nix/store/5nyjv3c38qfv6n3hs6wa4fawz9vz63qv-cudatoolkit-10.2.89/lib/libcublasLt_static.a
/nix/store/5nyjv3c38qfv6n3hs6wa4fawz9vz63qv-cudatoolkit-10.2.89/lib/stubs/libcuda.so
CUDA11_INCLUDE_DIR-NOTFOUND
libcublas11-NOTFOUND
libcudart11-NOTFOUND
libculibos11-NOTFOUND
libcublaslt11-NOTFOUND
libcuda11-NOTFOUND
CMake Error at cmake/FindCuda.cmake:92 (message):
  Could NOT find Cuda 11
Call Stack (most recent call first):
  cmake/FindCuda.cmake:112 (load_cuda)
  cublas_proxy/CMakeLists.txt:14 (find_package)


-- Configuring incomplete, errors occurred!
```

I also tried to add `.override { static = true; }`, but that doesn't change anything. Am I missing something?
