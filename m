From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang uses old glibs without C++20 module support.
Date: Tue, 22 Oct 2024 10:05:35 +0000
Message-ID: <350358.c2428853872@nixpkgs.nixlore.dev>
In-Reply-To: <350358@nixpkgs.nixlore.dev>
References: <350358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350358#issuecomment-2428853872
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> works with pkgsLLVM
>
> ```
> $ nix-shell -E '(import <nixpkgs>{}).pkgsLLVM.stdenv.mkDerivation { name = "build-env"; }'
> # $CXX -std=c++23 main.cpp
> # ./a.out
> hello
> ```
>
> `libcxxStdenv` works too.
>
> ```
> $ nix-shell -E '(import <nixpkgs>{}).llvmPackages.libcxxStdenv.mkDerivation { name = "build-env"; }'
> ...
> hello
> ```
Thanks so much! That works fine for single files, but when I use it with cmake it all breaks apart again :(

I've made a small test repo here.

https://github.com/yuannan/logging_c-23

My commands are pretty basic
``` sh
cd $(mktemp -d) &&
git clone git@github.com:yuannan/logging_c-23.git &&
cd logging_c-23 &&
mkdir build &&
cd build &&
cmake ../ -G Ninja &&
ninja
```
If I do this with the first shell I get:
``` sh
ninja
[1/8] Scanning /tmp/logging_c-23/Log/Log.cppm for CXX dependencies
FAILED: CMakeFiles/Log.dir/Log/Log.cppm.o.ddi 
"CMAKE_CXX_COMPILER_CLANG_SCAN_DEPS-NOTFOUND" -format=p1689 -- /nix/store/2cg22i7dji31zvxj4sjm6lx031pj6fgd-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/bin/x86_64-unknown-linux-gnu-clang++   -Wall -Wextra -Wpedantic -Werror -std=gnu++23 -x c++ /tmp/logging_c-23/Log/Log.cppm -c -o CMakeFiles/Log.dir/Log/Log.cppm.o -resource-dir "/nix/store/2cg22i7dji31zvxj4sjm6lx031pj6fgd-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/resource-root" -MT CMakeFiles/Log.dir/Log/Log.cppm.o.ddi -MD -MF CMakeFiles/Log.dir/Log/Log.cppm.o.ddi.d > CMakeFiles/Log.dir/Log/Log.cppm.o.ddi.tmp && mv CMakeFiles/Log.dir/Log/Log.cppm.o.ddi.tmp CMakeFiles/Log.dir/Log/Log.cppm.o.ddi
/bin/sh: line 1: CMAKE_CXX_COMPILER_CLANG_SCAN_DEPS-NOTFOUND: command not found
[2/8] Scanning /tmp/logging_c-23/main.cpp for CXX dependencies
FAILED: CMakeFiles/main.dir/main.cpp.o.ddi 
"CMAKE_CXX_COMPILER_CLANG_SCAN_DEPS-NOTFOUND" -format=p1689 -- /nix/store/2cg22i7dji31zvxj4sjm6lx031pj6fgd-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/bin/x86_64-unknown-linux-gnu-clang++   -Wall -Wextra -Wpedantic -Werror -std=gnu++23 -x c++ /tmp/logging_c-23/main.cpp -c -o CMakeFiles/main.dir/main.cpp.o -resource-dir "/nix/store/2cg22i7dji31zvxj4sjm6lx031pj6fgd-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/resource-root" -MT CMakeFiles/main.dir/main.cpp.o.ddi -MD -MF CMakeFiles/main.dir/main.cpp.o.ddi.d > CMakeFiles/main.dir/main.cpp.o.ddi.tmp && mv CMakeFiles/main.dir/main.cpp.o.ddi.tmp CMakeFiles/main.dir/main.cpp.o.ddi
/bin/sh: line 1: CMAKE_CXX_COMPILER_CLANG_SCAN_DEPS-NOTFOUND: command not found
ninja: build stopped: subcommand failed.
```
so I try to specify the toolchain with:
``` sh
cmake ../ -G Ninja -DCMAKE_CXX_COMPILER_CLANG_SCAN_DEPS:FILEPATH=$(which clang-scan-deps) && ninja
-- The CXX compiler identification is Clang 18.1.8
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/2cg22i7dji31zvxj4sjm6lx031pj6fgd-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/bin/x86_64-unknown-linux-gnu-clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done (0.3s)
-- Generating done (0.0s)
-- Build files have been written to: /tmp/logging_c-23/build
[1/8] Scanning /tmp/logging_c-23/Log/Log.cppm for CXX dependencies
FAILED: CMakeFiles/Log.dir/Log/Log.cppm.o.ddi 
"/nix/store/xiz1744sn3f7789hpf1xpb8cmpwcyij0-clang-18.1.8/bin/clang-scan-deps" -format=p1689 -- /nix/store/2cg22i7dji31zvxj4sjm6lx031pj6fgd-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/bin/x86_64-unknown-linux-gnu-clang++   -Wall -Wextra -Wpedantic -Werror -std=gnu++23 -x c++ /tmp/logging_c-23/Log/Log.cppm -c -o CMakeFiles/Log.dir/Log/Log.cppm.o -resource-dir "/nix/store/2cg22i7dji31zvxj4sjm6lx031pj6fgd-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/resource-root" -MT CMakeFiles/Log.dir/Log/Log.cppm.o.ddi -MD -MF CMakeFiles/Log.dir/Log/Log.cppm.o.ddi.d > CMakeFiles/Log.dir/Log/Log.cppm.o.ddi.tmp && mv CMakeFiles/Log.dir/Log/Log.cppm.o.ddi.tmp CMakeFiles/Log.dir/Log/Log.cppm.o.ddi
Error while scanning dependencies for /tmp/logging_c-23/Log/Log.cppm:
/tmp/logging_c-23/Log/Log.cppm:3:10: fatal error: 'print' file not found
[2/8] Scanning /tmp/logging_c-23/main.cpp for CXX dependencies
FAILED: CMakeFiles/main.dir/main.cpp.o.ddi 
"/nix/store/xiz1744sn3f7789hpf1xpb8cmpwcyij0-clang-18.1.8/bin/clang-scan-deps" -format=p1689 -- /nix/store/2cg22i7dji31zvxj4sjm6lx031pj6fgd-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/bin/x86_64-unknown-linux-gnu-clang++   -Wall -Wextra -Wpedantic -Werror -std=gnu++23 -x c++ /tmp/logging_c-23/main.cpp -c -o CMakeFiles/main.dir/main.cpp.o -resource-dir "/nix/store/2cg22i7dji31zvxj4sjm6lx031pj6fgd-x86_64-unknown-linux-gnu-clang-wrapper-18.1.8/resource-root" -MT CMakeFiles/main.dir/main.cpp.o.ddi -MD -MF CMakeFiles/main.dir/main.cpp.o.ddi.d > CMakeFiles/main.dir/main.cpp.o.ddi.tmp && mv CMakeFiles/main.dir/main.cpp.o.ddi.tmp CMakeFiles/main.dir/main.cpp.o.ddi
Error while scanning dependencies for /tmp/logging_c-23/main.cpp:
/tmp/logging_c-23/main.cpp:1:10: fatal error: 'print' file not found
ninja: build stopped: subcommand failed.
```
The second shell I get:
``` sh
[1/8] Scanning /tmp/logging_c-23/main.cpp for CXX dependencies
FAILED: CMakeFiles/main.dir/main.cpp.o.ddi 
"/nix/store/0b2ab873jxnhi68by7dg2hs6f3i5ngx9-clang-18.1.8/bin/clang-scan-deps" -format=p1689 -- /nix/store/rwmslxxcv7ppld8lj8m3bafwfwg4r5f3-clang-wrapper-18.1.8/bin/clang++   -Wall -Wextra -Wpedantic -Werror -std=gnu++23 -x c++ /tmp/logging_c-23/main.cpp -c -o CMakeFiles/main.dir/main.cpp.o -resource-dir "/nix/store/rwmslxxcv7ppld8lj8m3bafwfwg4r5f3-clang-wrapper-18.1.8/resource-root" -MT CMakeFiles/main.dir/main.cpp.o.ddi -MD -MF CMakeFiles/main.dir/main.cpp.o.ddi.d > CMakeFiles/main.dir/main.cpp.o.ddi.tmp && mv CMakeFiles/main.dir/main.cpp.o.ddi.tmp CMakeFiles/main.dir/main.cpp.o.ddi
Error while scanning dependencies for /tmp/logging_c-23/main.cpp:
/tmp/logging_c-23/main.cpp:1:10: fatal error: 'print' file not found
[2/8] Scanning /tmp/logging_c-23/Log/Log.cppm for CXX dependencies
FAILED: CMakeFiles/Log.dir/Log/Log.cppm.o.ddi 
"/nix/store/0b2ab873jxnhi68by7dg2hs6f3i5ngx9-clang-18.1.8/bin/clang-scan-deps" -format=p1689 -- /nix/store/rwmslxxcv7ppld8lj8m3bafwfwg4r5f3-clang-wrapper-18.1.8/bin/clang++   -Wall -Wextra -Wpedantic -Werror -std=gnu++23 -x c++ /tmp/logging_c-23/Log/Log.cppm -c -o CMakeFiles/Log.dir/Log/Log.cppm.o -resource-dir "/nix/store/rwmslxxcv7ppld8lj8m3bafwfwg4r5f3-clang-wrapper-18.1.8/resource-root" -MT CMakeFiles/Log.dir/Log/Log.cppm.o.ddi -MD -MF CMakeFiles/Log.dir/Log/Log.cppm.o.ddi.d > CMakeFiles/Log.dir/Log/Log.cppm.o.ddi.tmp && mv CMakeFiles/Log.dir/Log/Log.cppm.o.ddi.tmp CMakeFiles/Log.dir/Log/Log.cppm.o.ddi
Error while scanning dependencies for /tmp/logging_c-23/Log/Log.cppm:
/tmp/logging_c-23/Log/Log.cppm:3:10: fatal error: 'print' file not found
ninja: build stopped: subcommand failed.
```
Looks like whatever env I've got is not preserved when using CMake :(

Do you have any ideas on how to fix this?
