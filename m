From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Mon, 02 Feb 2026 23:18:35 +0000
Message-ID: <406675.c3837769793@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3837769793
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to test if this works or not to close it out, but now I am getting an error from bitsandbytes when i try to build off [master@`958b194a1887a0d7ee18905a732be242f4a75580`](https://github.com/NixOS/nixpkgs/commit/958b194a1887a0d7ee18905a732be242f4a75580).

Output of bitsandbytes build
```
nix-build --arg config '{ allowUnfree = true; cudaSupport = true; cudaCompatability = ["12.0"]; cudaForwardCompat = false; }' -A python3Packages.bitsandbytes -o result-bab --cores 4 .

[...snip]

-- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/3frkjwwd7d1b7cnn54fg627xmi72j1ba-python3.13-bitsandbytes-0.49.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fkgd453p7h0dlkhfkc4c7bkina4mrymw-python3.13-bitsandbytes-0.49.1-dist
         /nix/store/sqq94a21a0did91hy0sgfs2px0h3zbnl-python3.13-bitsandbytes-0.49.1
       Last 25 log lines:
       >   error: exception specification is incompatible with that of previous
       >   function "rsqrtf" (declared at line 621 of
       >   /nix/store/w2657dnk2y6970ph0fqkyr0x7j34m7kf-cuda-native-redist-12.8/include/crt/math_functions.h)
       >
       >     extern float rsqrtf (float __x) noexcept (true); extern float __rsqrtf (float __x) noexcept (true);
       >                                     ^
       >
       >
       >
       >   6 errors detected in the compilation of "CMakeCUDACompilerId.cu".
       >
       >   # --error 0x2 --
       >
       >
       >
       >
       >
       > Call Stack (most recent call first):
       >   /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/CMakeDetermineCUDACompiler.cmake:162 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:105 (enable_language)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/3frkjwwd7d1b7cnn54fg627xmi72j1ba-python3.13-bitsandbytes-0.49.1.drv
```
