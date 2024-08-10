From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Sat, 10 Aug 2024 05:52:35 +0000
Message-ID: <329836.c2279508588@nixpkgs.nixlore.dev>
In-Reply-To: <329836@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#issuecomment-2279508588
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CPU version build fine, but CUDA fails with:
> 
> ```
> CMake Error at /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6/share/cmake-3.29/Modules/FindCUDA/select_compute_arch.cmake:245 (message):
>   Unknown CUDA Architecture Name 9.0a in CUDA_SELECT_NVCC_ARCH_FLAGS
> Call Stack (most recent call first):
>   cmake/public/utils.cmake:398 (cuda_select_nvcc_arch_flags)
>   torch/CMakeLists.txt:338 (torch_cuda_get_nvcc_gencode_flag)
> 
> 
> CMake Error at /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6/share/cmake-3.29/Modules/FindCUDA/select_compute_arch.cmake:249 (message):
>   arch_bin wasn't set for some reason
> Call Stack (most recent call first):
>   cmake/public/utils.cmake:398 (cuda_select_nvcc_arch_flags)
>   torch/CMakeLists.txt:338 (torch_cuda_get_nvcc_gencode_flag)
> ```

Ok, the issue is that `select_compute_arch.cmake` is removed and then the counterpart in CMake is picked up, which isn't patched to recognize 9.0a. This is fixed by commenting out its removal (but not the other removal), like this:

https://github.com/danieldk/tgi-nix/blob/15bd4a978d6c2c8b04b7afc335d137dbe41e73df/pkgs/python-modules/torch/default.nix#L277

(Or the cmake derivation should be patched to modify the regexp to recognize the `a` suffix.)
