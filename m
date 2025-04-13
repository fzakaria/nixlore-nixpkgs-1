From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.arm-embedded.clangStdenv
Date: Sun, 13 Apr 2025 15:46:40 +0000
Message-ID: <395349.c2800004214@nixpkgs.nixlore.dev>
In-Reply-To: <395349@nixpkgs.nixlore.dev>
References: <395349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395349#issuecomment-2800004214
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the compiler arguments, compiler-rt's CMake does not pass any argument specifying the targeted ARM architecture profile.
```
/nix/store/j8g3lsngxhpdabgwayaiify2ygxrprm0-arm-none-eabi-gcc-wrapper-14-20241116/bin/arm-none-eabi-gcc \
  -DVISIBILITY_HIDDEN  -O3 -DNDEBUG -fno-lto -Werror=array-bounds \
  -Werror=uninitialized -Werror=shadow -Werror=empty-body -Werror=sizeof-pointer-memaccess -Werror=sizeof-array-argument -Wformat -std=c11 -Werror=builtin-declaration-mismatch\
 -fPIC -fno-builtin -fvisibility=hidden -fomit-frame-pointer \
  -MD -MT lib/builtins/CMakeFiles/clang_rt.builtins-arm.dir/arm/sync_fetch_and_add_4.S.obj -MF lib/builtins/CMakeFiles/clang_rt.builtins-arm.dir/arm/sync_fetch_and_add_4.S.obj.d \
  -o lib/builtins/CMakeFiles/clang_rt.builtins-arm.dir/arm/sync_fetch_and_add_4.S.obj \
  -c /build/compiler-rt-src-19.1.7/compiler-rt/lib/builtins/arm/sync_fetch_and_add_4.S
```

By default, `arm-none-eabi-gcc` targets ARM v4T (`-mcpu=arm7tdmi`). So the compilation error is expected.
```
compiler-rt-libc-arm-none-eabi> /build/compiler-rt-src-19.1.7/compiler-rt/lib/builtins/arm/sync-ops.h:22:2: error: #error DMB is only supported on ARMv6+
```

What bothers me is how was it working before??
