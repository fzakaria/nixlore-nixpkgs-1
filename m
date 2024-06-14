From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.torch: general cleanups and fixups
Date: Fri, 14 Jun 2024 16:22:25 +0000
Message-ID: <319711.c2168358050@nixpkgs.nixlore.dev>
In-Reply-To: <319711@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711#issuecomment-2168358050
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because PyTorch is still using FindCUDA, they need to vendor fixes like https://github.com/pytorch/pytorch/commit/7d10b06e1a7ff87eb38d39e01eb717bd1001714e

Without such a change, we get this error:

```console
python3.11-torch> CMake Error at /nix/store/ih3wsahlr3d787jc4kzqizp6syq6hy29-cmake-3.29.3/share/cmake-3.29/Modules/FindCUDA/select_compute_arch.cmake:245 (message):
python3.11-torch>   Unknown CUDA Architecture Name 9.0a in CUDA_SELECT_NVCC_ARCH_FLAGS
python3.11-torch> Call Stack (most recent call first):
python3.11-torch>   cmake/public/utils.cmake:401 (cuda_select_nvcc_arch_flags)
python3.11-torch>   cmake/public/cuda.cmake:348 (torch_cuda_get_nvcc_gencode_flag)
python3.11-torch>   cmake/Dependencies.cmake:44 (include)
python3.11-torch>   CMakeLists.txt:754 (include)
```

Gotta find out how to get theirs working with our CMake 🙃
