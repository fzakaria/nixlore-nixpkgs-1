From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Tue, 15 Oct 2024 15:45:47 +0000
Message-ID: <348568.c2414390912@nixpkgs.nixlore.dev>
In-Reply-To: <348568@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#issuecomment-2414390912
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode Any ideas about the followng error (staging, aarch64-darwin, llvmPackages_12.libcxx)?

```
-- Check for working CXX compiler: /nix/store/7qfjlhi98568y1ff5xy93607dgn3lfw8-clang-wrapper-12.0.1/bin/clang++
-- Check for working CXX compiler: /nix/store/7qfjlhi98568y1ff5xy93607dgn3lfw8-clang-wrapper-12.0.1/bin/clang++ - broken
CMake Error at /nix/store/xl246ny58q2xm0w7srsjkkd1j3f7hakg-cmake-3.30.4/share/cmake-3.30/Modules/CMakeTestCXXCompiler.cmake:73 (message):
  The C++ compiler

    "/nix/store/7qfjlhi98568y1ff5xy93607dgn3lfw8-clang-wrapper-12.0.1/bin/clang++"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/tmp/nix-build-libcxx-12.0.1.drv-0/libcxx-src-12.0.1/runtimes/build/CMakeFiles/CMakeScratch/TryCompile-Ul4rVU'
    
    Run Build Command(s): /nix/store/6qaz2a5vrp8bv8wyjcyfkmssxdcbdc2d-ninja-1.12.1/bin/ninja -v cmTC_70287
    [1/2] /nix/store/7qfjlhi98568y1ff5xy93607dgn3lfw8-clang-wrapper-12.0.1/bin/clang++   -isysroot /nix/store/9qf26qdqy34chms1vx44w2cm7mjg46nh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -MD -MT CMakeFiles/cmTC_70287.dir/testCXXCompiler.cxx.o -MF CMakeFiles/cmTC_70287.dir/testCXXCompiler.cxx.o.d -o CMakeFiles/cmTC_70287.dir/testCXXCompiler.cxx.o -c /tmp/nix-build-libcxx-12.0.1.drv-0/libcxx-src-12.0.1/runtimes/build/CMakeFiles/CMakeScratch/TryCompile-Ul4rVU/testCXXCompiler.cxx
    [2/2] : && /nix/store/7qfjlhi98568y1ff5xy93607dgn3lfw8-clang-wrapper-12.0.1/bin/clang++ -isysroot /nix/store/9qf26qdqy34chms1vx44w2cm7mjg46nh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -Wl,-search_paths_first -Wl,-headerpad_max_install_names  CMakeFiles/cmTC_70287.dir/testCXXCompiler.cxx.o -o cmTC_70287   && :
    FAILED: cmTC_70287 
    : && /nix/store/7qfjlhi98568y1ff5xy93607dgn3lfw8-clang-wrapper-12.0.1/bin/clang++ -isysroot /nix/store/9qf26qdqy34chms1vx44w2cm7mjg46nh-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -Wl,-search_paths_first -Wl,-headerpad_max_install_names  CMakeFiles/cmTC_70287.dir/testCXXCompiler.cxx.o -o cmTC_70287   && :
    ld: library not found for -lc++
    clang-12: error: linker command failed with exit code 1 (use -v to see invocation)
    ninja: build stopped: subcommand failed.
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)
```

Interestingly, before my PR, compilation fails later, in `compiler-rt-libc`. That error is also a mystery to me.
