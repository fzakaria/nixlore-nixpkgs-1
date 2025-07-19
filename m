From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lixPackageSets.git: 2.94.0-pre-20250704_362bfd827f52 -> 2.94.0-pre-20250711_ae00b1298353
Date: Sat, 19 Jul 2025 09:40:46 +0000
Message-ID: <424775.c3092215936@nixpkgs.nixlore.dev>
In-Reply-To: <424775@nixpkgs.nixlore.dev>
References: <424775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424775#issuecomment-3092215936
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as ready for review again since the failure already happens on the base so this update doesn't make anything worse. Of course it would still be good to fix the issue. Relevant excerpt from the CMake logs embedded in the Meson logs:

```
CMake binary for host machine is cached.
Extracting basic cmake information
CMake Toolchain: Calling CMake once to generate the compiler state
Calling CMake (['/nix/store/hvn9cprr3p61gjlahk9pq4bmp3zaxj4a-cmake-3.31.7/bin/cmake']) in /build/source/build/meson-private/__CMake_compiler_info__ with:
  - "--trace-expand"
  - "--trace-format=json-v1"
  - "--no-warn-unused-cli"
  - "--trace-redirect=cmake_trace.txt"
  - "-G"
  - "Ninja"
  - "-DCMAKE_TOOLCHAIN_FILE=/build/source/build/meson-private/__CMake_compiler_info__/CMakeMesonTempToolchainFile.cmake"
  - "."
WARNING: CMake Toolchain: Failed to determine CMake compilers state
 -- return code: 1
 -- stdout: Put cmake in trace mode, but with variables expanded.
 -- stdout: Put cmake in trace mode and sets the trace output format.
 -- stdout: Not searching for unused variables given on the command line.
 -- stdout: Put cmake in trace mode and redirect trace output to a file instead of stderr.
 -- stdout: Trace will be written to cmake_trace.txt
 -- stdout: -- The CXX compiler identification is Clang 19.1.7
 -- stdout: -- Detecting CXX compiler ABI info
 -- stdout: -- Detecting CXX compiler ABI info - failed
 -- stdout: -- Check for working CXX compiler: /nix/store/51gyhiwsp1lxkzfa5649b9piizq8fsgh-x86_64-unknown-linux-musl-clang-wrapper-19.1.7/bin/x86_64-unknown-linux-musl-clang++
 -- stdout: -- Check for working CXX compiler: /nix/store/51gyhiwsp1lxkzfa5649b9piizq8fsgh-x86_64-unknown-linux-musl-clang-wrapper-19.1.7/bin/x86_64-unknown-linux-musl-clang++ - broken
 -- stdout: -- Configuring incomplete, errors occurred!
 -- stdout: 
 -- stderr: CMake Warning (dev) at /nix/store/hvn9cprr3p61gjlahk9pq4bmp3zaxj4a-cmake-3.31.7/share/cmake-3.31/Modules/CMakeDetermineCXXCompiler.cmake:74 (mark_as_advanced):
 -- stderr:   Policy CMP0102 is not set: The variable named "CMAKE_CXX_COMPILER" is not
 -- stderr:   in the cache.  This results in an empty cache entry which is no longer
 -- stderr:   created when policy CMP0102 is set to NEW.  Run "cmake --help-policy
 -- stderr:   CMP0102" for policy details.  Use the cmake_policy command to set the
 -- stderr:   policy and suppress this warning.
 -- stderr: Call Stack (most recent call first):
 -- stderr:   CMakeLists.txt:3 (project)
 -- stderr: This warning is for project developers.  Use -Wno-dev to suppress it.
 -- stderr: 
 -- stderr: CMake Error at /nix/store/hvn9cprr3p61gjlahk9pq4bmp3zaxj4a-cmake-3.31.7/share/cmake-3.31/Modules/CMakeTestCXXCompiler.cmake:73 (message):
 -- stderr:   The C++ compiler
 -- stderr: 
 -- stderr:     "/nix/store/51gyhiwsp1lxkzfa5649b9piizq8fsgh-x86_64-unknown-linux-musl-clang-wrapper-19.1.7/bin/x86_64-unknown-linux-musl-clang++"
 -- stderr: 
 -- stderr:   is not able to compile a simple test program.
 -- stderr: 
 -- stderr:   It fails with the following output:
 -- stderr: 
 -- stderr:     Change Dir: '/build/source/build/meson-private/__CMake_compiler_info__/CMakeFiles/CMakeScratch/TryCompile-KP6xlj'
 -- stderr: 
 -- stderr:     Run Build Command(s): /nix/store/ac8gl7n529sp9684hwxpsbmjbgpjkvf4-ninja-1.12.1/bin/ninja -v cmTC_bd1e3
 -- stderr:     [1/2] /nix/store/51gyhiwsp1lxkzfa5649b9piizq8fsgh-x86_64-unknown-linux-musl-clang-wrapper-19.1.7/bin/x86_64-unknown-linux-musl-clang++    -MD -MT CMakeFiles/cmTC_bd1e3.dir/testCXXCompiler.cxx.o -MF CMakeFiles/cmTC_bd1e3.dir/testCXXCompiler.cxx.o.d -o CMakeFiles/cmTC_bd1e3.dir/testCXXCompiler.cxx.o -c /build/source/build/meson-private/__CMake_compiler_info__/CMakeFiles/CMakeScratch/TryCompile-KP6xlj/testCXXCompiler.cxx
 -- stderr:     clang++: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
 -- stderr:     [2/2] : && /nix/store/51gyhiwsp1lxkzfa5649b9piizq8fsgh-x86_64-unknown-linux-musl-clang-wrapper-19.1.7/bin/x86_64-unknown-linux-musl-clang++   CMakeFiles/cmTC_bd1e3.dir/testCXXCompiler.cxx.o -o cmTC_bd1e3   && :
 -- stderr:     FAILED: cmTC_bd1e3
 -- stderr:     : && /nix/store/51gyhiwsp1lxkzfa5649b9piizq8fsgh-x86_64-unknown-linux-musl-clang-wrapper-19.1.7/bin/x86_64-unknown-linux-musl-clang++   CMakeFiles/cmTC_bd1e3.dir/testCXXCompiler.cxx.o -o cmTC_bd1e3   && :
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: warning: libc.so.6, needed by /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1, not found (try using -rpath or -rpath-link)
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: warning: ld-linux-x86-64.so.2, needed by /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1, not found (try using -rpath or -rpath-link)
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `memset@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `strlen@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `pthread_setspecific@GLIBC_2.34'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `mmap@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `pthread_cond_broadcast@GLIBC_2.3.2'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `pthread_getspecific@GLIBC_2.34'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `pthread_once@GLIBC_2.34'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `getpagesize@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `pthread_mutex_lock@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `realloc@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `pthread_cond_wait@GLIBC_2.3.2'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `calloc@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `pthread_mutex_unlock@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `malloc@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `pthread_key_create@GLIBC_2.34'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `__tls_get_addr@GLIBC_2.3'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `memmove@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `abort@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `memcpy@GLIBC_2.14'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `munmap@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `free@GLIBC_2.2.5'
 -- stderr:     /nix/store/jncwlw2mqkap6baffah6d7ihfqrrrnb8-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib/libgcc_s.so.1: undefined reference to `_dl_find_object@GLIBC_2.35'
 -- stderr:     clang++: error: linker command failed with exit code 1 (use -v to see invocation)
 -- stderr:     ninja: build stopped: subcommand failed.
 -- stderr: 
 -- stderr: 
 -- stderr: 
 -- stderr: 
 -- stderr: 
 -- stderr:   CMake will not be able to correctly generate this project.
 -- stderr: Call Stack (most recent call first):
 -- stderr:   CMakeLists.txt:3 (project)
 -- stderr: 
 -- stderr: 
 -- stderr: 
```

It seems like somehow it tries to link against the wrong libgcc.
