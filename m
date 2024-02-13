From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Tue, 13 Feb 2024 19:57:16 +0000
Message-ID: <288644.c1942322211@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1942322211
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So problem currently is that while while compiling with the same buildinputs works when just running the `cargo xtask --release` builds fine, `nix-build -A zluta` with this configuration results in the following:

```
error: failed to run custom build command for `llvm-sys v150.1.2 (/build/source/ext/llvm-sys.rs)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/llvm-sys-15b6c27fc49b5c7a/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=/build/source/ext/llvm-project/llvm
  cargo:rerun-if-changed=/build/source/ext/llvm-sys.rs/build.cmake
  CMAKE_TOOLCHAIN_FILE_x86_64-unknown-linux-gnu = None
  CMAKE_TOOLCHAIN_FILE_x86_64_unknown_linux_gnu = None
  HOST_CMAKE_TOOLCHAIN_FILE = None
  CMAKE_TOOLCHAIN_FILE = None
  CMAKE_GENERATOR_x86_64-unknown-linux-gnu = None
  CMAKE_GENERATOR_x86_64_unknown_linux_gnu = None
  HOST_CMAKE_GENERATOR = None
  CMAKE_GENERATOR = None
  CMAKE_PREFIX_PATH_x86_64-unknown-linux-gnu = None
  CMAKE_PREFIX_PATH_x86_64_unknown_linux_gnu = None
  HOST_CMAKE_PREFIX_PATH = None
  CMAKE_PREFIX_PATH = Some("/nix/store/4k89msq5ifwlcizq9kc5dkf5kfbmpnfq-compiler-rt-libc-16.0.6-dev:/nix/store/7dnixd9bx0a84b8anifscwmy1dydds71-compiler-rt-libc-16.0.6")
  CMAKE_x86_64-unknown-linux-gnu = None
  CMAKE_x86_64_unknown_linux_gnu = None
  HOST_CMAKE = None
  CMAKE = None
  running: cd "/build/source/target/release/build/llvm-sys-65bdd1fa3c987ace/out/build" && CMAKE_PREFIX_PATH="/nix/store/4k89msq5ifwlcizq9kc5dkf5kfbmpnfq-compiler-rt-libc-16.0.6-dev:/nix/store/7dnixd9bx0a84b8anifscwmy1dydds71-compiler-rt-libc-16.0.6" "cmake" "/build/source/ext/llvm-project/llvm" "-DLLVM_ENABLE_TERMINFO=OFF" "-DLLVM_BUILD_TOOLS=OFF" "-DLLVM_TARGETS_TO_BUILD=" "-DLLVM_ENABLE_PROJECTS=" "-DCMAKE_PROJECT_INCLUDE_BEFORE=/build/source/ext/llvm-sys.rs/build.cmake" "-DCMAKE_INSTALL_PREFIX=/build/source/target/release/build/llvm-sys-65bdd1fa3c987ace/out" "-DCMAKE_C_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_C_COMPILER=/nix/store/4cjqvbp1jbkps185wl8qnbjpf8bdy8j9-gcc-wrapper-13.2.0/bin/gcc" "-DCMAKE_CXX_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_CXX_COMPILER=/nix/store/4cjqvbp1jbkps185wl8qnbjpf8bdy8j9-gcc-wrapper-13.2.0/bin/g++" "-DCMAKE_ASM_FLAGS= -ffunction-sections -fdata-sections -fPIC -m64" "-DCMAKE_ASM_COMPILER=/nix/store/4cjqvbp1jbkps185wl8qnbjpf8bdy8j9-gcc-wrapper-13.2.0/bin/gcc" "-DCMAKE_BUILD_TYPE=Release"

  --- stderr
  thread 'main' panicked at /build/zluda-3-vendor.tar.gz/cmake/src/lib.rs:1098:5:

  failed to execute command: No such file or directory (os error 2)
  is `cmake` not installed?

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
warning: `zluda_dnn` (lib) generated 13 warnings
error: builder for '/nix/store/s7ryy831swlhjbvpxhf7wsnc19vh303k-zluda-3.drv' failed with exit code 101;
       last 10 log lines:
       >   --- stderr
       >   thread 'main' panicked at /build/zluda-3-vendor.tar.gz/cmake/src/lib.rs:1098:5:
       >
       >   failed to execute command: No such file or directory (os error 2)
       >   is `cmake` not installed?
       >
       >   build script failed, must exit now
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       > warning: `zluda_dnn` (lib) generated 13 warnings
       For full logs, run 'nix log /nix/store/s7ryy831swlhjbvpxhf7wsnc19vh303k-zluda-3.drv'.
```

Not sure how to fix the issue so help is appreciated.
