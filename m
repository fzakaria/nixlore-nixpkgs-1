From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catboost: 1.2.7 -> 1.2.8
Date: Tue, 13 May 2025 02:56:14 +0000
Message-ID: <399028.c2874918594@nixpkgs.nixlore.dev>
In-Reply-To: <399028@nixpkgs.nixlore.dev>
References: <399028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399028#issuecomment-2874918594
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python package fails to build with
```
running build_ext
Buildling _catboost with cmake and ninja
target_platform=linux-x86_64. Building targets _catboost with PIC
Running "cmake /build/source -B /build/source/catboost/python-package/build/temp.linux-x86_64-cpython-312 -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_TOOLCHAIN_FILE=/build/source/build/toolchains/clang.toolchain -DCMAKE_PROJECT_TOP_LEVEL_INCLUDES=/build/source/cmake/conan_provider.cmake --log-level=VERBOSE -DCMAKE_POSITION_INDEPENDENT_CODE=On -DCATBOOST_COMPONENTS=python-package -DHAVE_CUDA=no -DPython3_ROOT_DIR=/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10"
CMake Error: CMake was unable to find a build program corresponding to "Ninja".  CMAKE_MAKE_PROGRAM is not set.  You probably need to select a different build tool.
CMake Error: CMAKE_ASM_COMPILER not set, after EnableLanguage
```
I'm not sure I'm using `pypaBuildFlags` correctly.
