From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 21:10:09 +0000
Message-ID: <383387.c2672689193@nixpkgs.nixlore.dev>
In-Reply-To: <383387@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#issuecomment-2672689193
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have simplified the changes somehow in [2186263](https://github.com/NixOS/nixpkgs/commit/21862634ccc7f2453cad20ea2c354f4539d90e13):
> 
>     * removed the cross-compilation fixes
> 
>     * used fetchpatch to apply the patch
> 
>     * refactor cmakeFlagsCudaArchitectures and cmakeFlagsRocmTargets
> 
> 
> I also tested that everything compiles just nice on all 4 platforms: linux-x86_64 linux-aarch64 darwin-x86_64 darwin-aarch64
> 
> I will now compile cuda and rocm on linux-x86_64 and merge if everything is OK
> 
> Thank you!

It looks like the crossPkgs build has broken with the removed `CMAKE_SYSTEM_{NAME,PROCESSOR}`, and the ggml install removal patch not being here anymore. You may want to add those back in

```
❯ nix build github:NixOS/nixpkgs/21862634ccc7f2453cad20ea2c354f4539d90e13#pkgsCross.aarch64-multiplatform.ollama
error: builder for '/nix/store/l73nhybcr0h0xhq28gl640sx705mn7nm-ollama-aarch64-unknown-linux-gnu-0.5.11.drv' failed with exit code 2;
       last 25 log lines:
       > aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-mavx512vnni'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mamx-tile'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mavx512bf16'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mamx-int8'
       > make[2]: *** [ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/build.make:177: ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/amx/mmq.cpp.o] Error 1
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mavx512vnni'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mamx-tile'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mavx512vbmi'
       > aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-mavx512bf16'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mamx-int8'
       > make[2]: *** [ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/build.make:121: ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/ggml-cpu-hbm.cpp.o] Error 1
       > aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-mamx-tile'
       > aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-mamx-int8'
       > make[2]: *** [ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/build.make:135: ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/ggml-cpu-quants.c.o] Error 1
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mavx512bf16'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mavx512vnni'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mamx-tile'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mamx-int8'
       > make[2]: *** [ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/build.make:149: ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/ggml-cpu-traits.cpp.o] Error 1
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mavx512bf16'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mamx-tile'
       > aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-mamx-int8'
       > make[2]: *** [ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/build.make:163: ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/amx/amx.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:609: ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/l73nhybcr0h0xhq28gl640sx705mn7nm-ollama-aarch64-unknown-linux-gnu-0.5.11.drv'.
mitch in  jump in nixpkgs on  master [⇡] took 8s
```
