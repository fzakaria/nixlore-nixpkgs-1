From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rocmPackages_[56].miopen` tests fail to build, `rocmPackages_6.miopen` is broken
Date: Wed, 27 Mar 2024 23:28:16 +0000
Message-ID: <299156.c2024149193@nixpkgs.nixlore.dev>
In-Reply-To: <299156@nixpkgs.nixlore.dev>
References: <299156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299156#issuecomment-2024149193
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got most tests to build with https://github.com/dwf/nixpkgs/commit/60d972d0965e0fa2e677713ac08585bf02522992 but a few problems persist.

for miopen 5.7.1, I think I just don't have compatible hardware, or have to set some environment variable perhaps.
```
[ 96%] Linking CXX executable ../../bin/test_api_convbiasactiv
terminate called after throwing an instance of 'miopen::Exception'
  what():  /build/source/src/hip/handlehip.cpp:133: No device
CMake Error at /nix/store/17r6ld906midfv8y7997fd56s7a87vrg-cmake-3.28.3/share/cmake-3.28/Modules/GoogleTestAddTests.cmake:112 (message):
  Error running test executable.

    Path: '/build/source/build/bin/test_api_convbiasactiv'
    Result: Subprocess aborted
    Output:


Call Stack (most recent call first):
  /nix/store/17r6ld906midfv8y7997fd56s7a87vrg-cmake-3.28.3/share/cmake-3.28/Modules/GoogleTestAddTests.cmake:225 (gtest_discover_tests_impl)


make[3]: *** [test/gtest/CMakeFiles/test_api_convbiasactiv.dir/build.make:141: bin/test_api_convbiasactiv] Error 1
make[3]: *** Deleting file 'bin/test_api_convbiasactiv'
make[2]: *** [CMakeFiles/Makefile2:15718: test/gtest/CMakeFiles/test_api_convbiasactiv.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
```
For miopen 6.0.2, it's the error I encountered before:
```
[ 78%] Linking CXX executable ../../bin/test_tuna_net
/build/source/build/bin/test_tuna_net: symbol lookup error: /build/source/build/lib/libMIOpen.so.1: undefined symbol: LLVMInitializeX86TargetInfo
CMake Error at /nix/store/17r6ld906midfv8y7997fd56s7a87vrg-cmake-3.28.3/share/cmake-3.28/Modules/GoogleTestAddTests.cmake:112 (message):
  Error running test executable.

    Path: '/build/source/build/bin/test_tuna_net'
    Result: 127
    Output:


Call Stack (most recent call first):
  /nix/store/17r6ld906midfv8y7997fd56s7a87vrg-cmake-3.28.3/share/cmake-3.28/Modules/GoogleTestAddTests.cmake:225 (gtest_discover_tests_impl)


make[3]: *** [test/gtest/CMakeFiles/test_tuna_net.dir/build.make:140: bin/test_tuna_net] Error 1
make[3]: *** Deleting file 'bin/test_tuna_net'
make[2]: *** [CMakeFiles/Makefile2:16810: test/gtest/CMakeFiles/test_tuna_net.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
```
