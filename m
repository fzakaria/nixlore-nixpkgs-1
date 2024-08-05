From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.llvmPackages_19.compiler-rt
Date: Mon, 05 Aug 2024 22:17:41 +0000
Message-ID: <329838.c2270013983@nixpkgs.nixlore.dev>
In-Reply-To: <329838@nixpkgs.nixlore.dev>
References: <329838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329838#issuecomment-2270013983
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unable to reproduce this.

It's reproducible by building `llvmPackages_git.compiler-rt-no-libc` at version `20.0.0-unstable-2024-07-28`:
```
nix-repl> :b inputs.nixpkgs.legacyPackages.x86_64-linux.llvmPackages_git.compiler-rt-no-libc
error: builder for '/nix/store/xwg6nlz8m0bha4p1aklapczzy2lpab9r-compiler-rt-20.0.0-unstable-2024-07-28.drv' failed with exit code 1;
       last 25 log lines:
       >
       >   Objects of target "RTSanitizerCommon.x86_64" referenced but no such target
       >   exists.
       > Call Stack (most recent call first):
       >   lib/ctx_profile/CMakeLists.txt:25 (add_compiler_rt_runtime)
       >
       > 
       > CMake Error at cmake/Modules/AddCompilerRT.cmake:357 (add_library):
       >   Error evaluating generator expression:
       >
       >     $<TARGET_OBJECTS:RTSanitizerCommon.x86_64>
       >
       >   Objects of target "RTSanitizerCommon.x86_64" referenced but no such target
       >   exists.
       > Call Stack (most recent call first):
       >   lib/ctx_profile/CMakeLists.txt:25 (add_compiler_rt_runtime)
       >
       > 
       > CMake Error at cmake/Modules/AddCompilerRT.cmake:357 (add_library):
       >   No SOURCES given to target: clang_rt.ctx_profile-x86_64
       > Call Stack (most recent call first):
       >   lib/ctx_profile/CMakeLists.txt:25 (add_compiler_rt_runtime)
       >
       > 
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run 'nix log /nix/store/xwg6nlz8m0bha4p1aklapczzy2lpab9r-compiler-rt-20.0.0-unstable-2024-07-28.drv'.
```
Building version `19.0.0-unstable-2024-07-21` works fine:
```
nix-repl> :b llvmPackages_git.compiler-rt-no-libc

This derivation produced the following outputs:
  dev -> /nix/store/s34myijw3y2fkzkzc8zic9hkyxp8s3fi-compiler-rt-libc-19.0.0-unstable-2024-07-21-dev
  out -> /nix/store/727m6g4znkgds0b7bifwh7kcawsdhrp1-compiler-rt-libc-19.0.0-unstable-2024-07-21
```
