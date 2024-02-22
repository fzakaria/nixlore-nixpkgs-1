From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: compiler-rt (x86_64-linux -> aarch64-android)
Date: Thu, 22 Feb 2024 10:54:29 +0000
Message-ID: <269077.c1959192612@nixpkgs.nixlore.dev>
In-Reply-To: <269077@nixpkgs.nixlore.dev>
References: <269077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269077#issuecomment-1959192612
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm stuck at the configure phase of `libunwind-aarch64-unknown-linux-android`:
```
libunwind-aarch64-unknown-linux-android> -- The C compiler identification is Clang 16.0.6
libunwind-aarch64-unknown-linux-android> -- The CXX compiler identification is Clang 16.0.6
libunwind-aarch64-unknown-linux-android> -- The ASM compiler identification is Clang with GNU-like command-line
libunwind-aarch64-unknown-linux-android> -- Found assembler: /nix/store/km611q348425sfdxq5qdzyjfqzarvxp7-aarch64-unknown-linux-android-clang-wrapper-16.0.6/bin/aarch64-unknown-linux-android-clang
libunwind-aarch64-unknown-linux-android> -- Detecting C compiler ABI info
libunwind-aarch64-unknown-linux-android> -- Detecting C compiler ABI info - failed
libunwind-aarch64-unknown-linux-android> -- Check for working C compiler: /nix/store/km611q348425sfdxq5qdzyjfqzarvxp7-aarch64-unknown-linux-android-clang-wrapper-16.0.6/bin/aarch64-unknown-linux-android-clang
libunwind-aarch64-unknown-linux-android> -- Check for working C compiler: /nix/store/km611q348425sfdxq5qdzyjfqzarvxp7-aarch64-unknown-linux-android-clang-wrapper-16.0.6/bin/aarch64-unknown-linux-android-clang - 
broken
libunwind-aarch64-unknown-linux-android> CMake Error at /nix/store/wn9nlnmyfd1x6ps3zmy04yxjyw3iji86-cmake-3.27.8/share/cmake-3.27/Modules/CMakeTestCCompiler.cmake:67 (message):
libunwind-aarch64-unknown-linux-android>   The C compiler
libunwind-aarch64-unknown-linux-android>     "/nix/store/km611q348425sfdxq5qdzyjfqzarvxp7-aarch64-unknown-linux-android-clang-wrapper-16.0.6/bin/aarch64-unknown-linux-android-clang"
libunwind-aarch64-unknown-linux-android>   is not able to compile a simple test program.
libunwind-aarch64-unknown-linux-android>   It fails with the following output:
libunwind-aarch64-unknown-linux-android>     Change Dir: '/build/libunwind-src-16.0.6/runtimes/build/CMakeFiles/CMakeScratch/TryCompile-fxh2CC'
libunwind-aarch64-unknown-linux-android>     Run Build Command(s): /nix/store/msbzwb470a7gqbsv2xvdd4jcrpkl4hmb-ninja-1.11.1/bin/ninja -v cmTC_a4c99
libunwind-aarch64-unknown-linux-android>     [1/2] /nix/store/km611q348425sfdxq5qdzyjfqzarvxp7-aarch64-unknown-linux-android-clang-wrapper-16.0.6/bin/aarch64-unknown-linux-android-clang    -MD -MT CMakeFiles/cmT
C_a4c99.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_a4c99.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_a4c99.dir/testCCompiler.c.o -c /build/libunwind-src-16.0.6/runtimes/build/CMakeFiles/CMakeScratch/TryCompile-fxh
2CC/testCCompiler.c
libunwind-aarch64-unknown-linux-android>     [2/2] : && /nix/store/km611q348425sfdxq5qdzyjfqzarvxp7-aarch64-unknown-linux-android-clang-wrapper-16.0.6/bin/aarch64-unknown-linux-android-clang   CMakeFiles/cmTC_a4
c99.dir/testCCompiler.c.o -o cmTC_a4c99   && :
libunwind-aarch64-unknown-linux-android>     FAILED: cmTC_a4c99
libunwind-aarch64-unknown-linux-android>     : && /nix/store/km611q348425sfdxq5qdzyjfqzarvxp7-aarch64-unknown-linux-android-clang-wrapper-16.0.6/bin/aarch64-unknown-linux-android-clang   CMakeFiles/cmTC_a4c99.di
r/testCCompiler.c.o -o cmTC_a4c99   && :
libunwind-aarch64-unknown-linux-android>     aarch64-unknown-linux-android-ld.lld: error: unable to find library -l:libunwind.a
libunwind-aarch64-unknown-linux-android>     aarch64-unknown-linux-android-ld.lld: error: unable to find library -l:libunwind.a
libunwind-aarch64-unknown-linux-android>     clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
libunwind-aarch64-unknown-linux-android>     ninja: build stopped: subcommand failed.
```
Also not sure if the patch breaks prebuilt (NDK) compilers.
