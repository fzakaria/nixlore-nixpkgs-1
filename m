From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.arm-embedded.clangStdenv
Date: Sun, 13 Apr 2025 17:06:23 +0000
Message-ID: <395349.c2800035379@nixpkgs.nixlore.dev>
In-Reply-To: <395349@nixpkgs.nixlore.dev>
References: <395349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395349#issuecomment-2800035379
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The target specified to CMake is correct.
```
-- cmake c compiler target: arm-none-eabi
```

`arm-none-eabi` is an alias to `armv4t-none-eabi` in Clang from my tests.
```
clang -v --target=arm-none-eabi
...
-cc1 -triple armv4t-unknown-none-eabi
```

I tried to hardcode the target in `pkgs/development/compilers/llvm/common/compiler-rt/default.nix` like this:
```
  cmakeFlags =
    [
      "-DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON"
      # "-DCMAKE_C_COMPILER_TARGET=${stdenv.hostPlatform.config}"
      "-DCMAKE_C_COMPILER_TARGET=armv4t-none-eabi"
      # "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
      "-DCMAKE_ASM_COMPILER_TARGET=armv4t-none-eabi"
    ]
```
And it compiled.

That means the issue is that compiler-rt's CMake does not interpret `arm-none-eabi` as `armv4t-none-eabi` like Clang and Rust.
