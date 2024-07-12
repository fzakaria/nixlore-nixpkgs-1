From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Fri, 12 Jul 2024 19:15:02 +0000
Message-ID: <297144.c2226214624@nixpkgs.nixlore.dev>
In-Reply-To: <297144@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#issuecomment-2226214624
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvmPackages_12.clangWithLibcAndBasicRtAndLibcxx` fails to compile due to `compiler-rt`:
```
compiler-rt>     clang-12: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
compiler-rt>     Linking C executable cmTC_b0eb1
compiler-rt>     /nix/store/hyr25rm1gxiz04bbdvdk7a6291anq685-cmake-3.29.6/bin/cmake -E cmake_link_script CMakeFiles/cmTC_b0eb1.dir/link.txt --verbose=1
compiler-rt>     /nix/store/278ccfykw0mg3a4rbsql4s4jxwyjzcd8-clang-wrapper-12.0.1/bin/clang --target=aarch64-unknown-linux-gnu CMakeFiles/cmTC_b0eb1.dir/testCCompiler.c.o -o cmTC_b0eb1
compiler-rt>     /nix/store/1jbqn7z7rh2q23nda4r66hr601z0w753-binutils-2.42/bin/ld: cannot find -lc: No such file or directory
compiler-rt>     clang-12: error: linker command failed with exit code 1 (use -v to see invocation)
compiler-rt>     make[1]: *** [CMakeFiles/cmTC_b0eb1.dir/build.make:100: cmTC_b0eb1] Error 1
compiler-rt>     make[1]: Leaving directory '/build/compiler-rt-12.0.1.src/build/CMakeFiles/CMakeScratch/TryCompile-agZWJE'
compiler-rt>     make: *** [Makefile:127: cmTC_b0eb1/fast] Error 2
```
