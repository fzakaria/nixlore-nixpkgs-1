From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Fri, 28 Feb 2025 15:58:47 +0000
Message-ID: <382957.c2691008818@nixpkgs.nixlore.dev>
In-Reply-To: <382957@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#issuecomment-2691008818
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  is this override even needed?

@TomaSajt Removing the override throws a cmake error.
```nix-build -A veridian```  Could not find a package configuration file provided by "mimalloc" with any
```bash

get/x86_64-unknown-linux-gnu/release/build/veridian_slang-7b8778771ffeb60f/out/slang-wrapper-install/build" && CMAKE_PREFIX_PATH="" "cmake" "/build/source/veridian-slang/slang_wrapper" "-DCMAKE_PREFIX_PATH=/nix/store/9076h6gx2cip3c1lzlag3vnz8zxq7f1d-sv-lang-7.0" "-DCMAKE_INSTALL_PREFIX=/build/source/target/x86_64-unknown-linux-gnu/release/build/veridian_slang-7b8778771ffeb60f/out/slang-wrapper-install" "-DCMAKE_C_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_C_COMPILER=/nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/bin/cc" "-DCMAKE_CXX_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_CXX_COMPILER=/nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/bin/c++" "-DCMAKE_ASM_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_ASM_COMPILER=/nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/bin/cc" "-DCMAKE_BUILD_TYPE=Release"
  -- The CXX compiler identification is GNU 14.2.1
  -- Detecting CXX compiler ABI info
  -- Detecting CXX compiler ABI info - done
  -- Check for working CXX compiler: /nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/bin/c++ - skipped
  -- Detecting CXX compile features
  -- Detecting CXX compile features - done
  -- Found Boost: /nix/store/fby1ydpragv60ykvj0c9k3f4ghxkmkyn-boost-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found version "1.87.0")
  -- Configuring incomplete, errors occurred!

  --- stderr
  CMake Warning (dev) at /nix/store/wjb1rq9xgxzq6n1b7pbrbsk5lrdn9qc7-cmake-3.31.3/share/cmake-3.31/Modules/CMakeFindDependencyMacro.cmake:76 (find_package):
    Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
    --help-policy CMP0167" for policy details.  Use the cmake_policy command to
    set the policy and suppress this warning.

  Call Stack (most recent call first):
    /nix/store/9076h6gx2cip3c1lzlag3vnz8zxq7f1d-sv-lang-7.0/lib/cmake/slang/slangConfig.cmake:30 (find_dependency)
    CMakeLists.txt:9 (find_package)
  This warning is for project developers.  Use -Wno-dev to suppress it.

  CMake Error at /nix/store/wjb1rq9xgxzq6n1b7pbrbsk5lrdn9qc7-cmake-3.31.3/share/cmake-3.31/Modules/CMakeFindDependencyMacro.cmake:76 (find_package):
    By not providing "Findmimalloc.cmake" in CMAKE_MODULE_PATH this project has
    asked CMake to find a package configuration file provided by "mimalloc",
    but CMake did not find one.

    Could not find a package configuration file provided by "mimalloc" with any
    of the following names:

      mimallocConfig.cmake
      mimalloc-config.cmake

    Add the installation prefix of "mimalloc" to CMAKE_PREFIX_PATH or set
    "mimalloc_DIR" to a directory containing one of the above files.  If
    "mimalloc" provides a separate development package or SDK, be sure it has
    been installed.
  Call Stack (most recent call first):
    /nix/store/9076h6gx2cip3c1lzlag3vnz8zxq7f1d-sv-lang-7.0/lib/cmake/slang/slangConfig.cmake:31 (find_dependency)
    CMakeLists.txt:9 (find_package)


  thread 'main' panicked at /build/veridian-0-unstable-2024-12-25-vendor/cmake-0.1.50/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  ```
