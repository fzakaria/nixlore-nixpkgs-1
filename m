From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] opencv4: support 10 <= cuda < 12
Date: Wed, 17 Jan 2024 20:06:16 +0000
Message-ID: <281616.c1896605689@nixpkgs.nixlore.dev>
In-Reply-To: <281616@nixpkgs.nixlore.dev>
References: <281616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281616#issuecomment-1896605689
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current build fails with the following errors:
```
$ nix-build -E 'with import ./. { config.cudaSupport = true; config.allowUnfree = true; }; opencv4.override({ enableCuda = true; cudaPackages = cudaPackages_10_0;  })'
...
/nix/store/68qbq5jzwljpl0w6i1qj2l66k129l0ii-glibc-2.38-27-dev/include/linux/types.h:12:27: error: expected initializer before '__s128'
 typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
                            ^~~~~~
 ...
 CMake Error at opencv_test_cudev_generated_test_arithm_func.cu.o.Release.cmake:280 (message):
  Error generating file
  /build/source/build/modules/cudev/test/CMakeFiles/opencv_test_cudev.dir//./opencv_test_cudev_generated_test_arithm_func.cu.o


make[2]: *** [modules/cudev/test/CMakeFiles/opencv_test_cudev.dir/build.make:77: modules/cudev/test/CMakeFiles/opencv_test_cudev.dir/opencv_test_cudev_generated_test_arithm_func.cu.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3765: modules/cudev/test/CMakeFiles/opencv_test_cudev.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

AFAICT, this is an issue with the underying C compiler not able to support these libc type extensions. `nvcc` seems to support this, but gcc 8.5 (which is available in cuda10 packages) does not.

The odd part is that 22.11 allows for this scenario.
