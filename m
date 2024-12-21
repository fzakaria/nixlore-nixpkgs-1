From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Sat, 21 Dec 2024 20:40:03 +0000
Message-ID: <365493.rc1894685004@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1894215349@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1894215349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1894685004
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -19,13 +22,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    rev = "v${finalAttrs.version}";
> +    rev = "refs/tags/v${finalAttrs.version}";
>      hash = "sha256-BnrULjcWVBAOHfxlmd1RTQ8gfwlfZcwrUyLU27/9Z3M=";
>    };
>  
> -  # optional only to avoid linux rebuild
> +  # Optional only to avoid Linux rebuild.
>    patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./macos-11-sdk-compat.patch ];

Looks like `x86_64-darwin` build is broken.

https://logs.ofborg.org/?key=nixos/nixpkgs.365493&attempt_id=a8e73085-8924-4cee-9da6-28772b25c034

```text
build flags: -j1 SHELL=/nix/store/7ka6l083nbz2q7p9x8xi1nf9s83sa6w4-bash-5.2p37/bin/bash
[  0%] Building C object lib/jsmn/CMakeFiles/jsmn.dir/jsmn.c.o
[  0%] Linking C static library ../../library/libjsmn.a
[  0%] Built target jsmn
[  0%] Building C object lib/sqlite-amalgamation-3450200/CMakeFiles/sqlite3.dir/sqlite3.c.o
[  0%] Linking C static library ../../library/libsqlite3.a
[  0%] Built target sqlite3
[  0%] Building C object tools/xxd-c/CMakeFiles/xxd-c.dir/xxd-c.c.o
[  0%] Linking C executable ../../bin/xxd-c
[  0%] Built target xxd-c
[  0%] Building C object src/wasm/CMakeFiles/vmlib-static.dir/__/__/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/darwin/platform_init.c.o
[  0%] Building C object src/wasm/CMakeFiles/vmlib-static.dir/__/__/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_blocking_op.c.o
[  0%] Building C object src/wasm/CMakeFiles/vmlib-static.dir/__/__/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_clock.c.o
[  0%] Building C object src/wasm/CMakeFiles/vmlib-static.dir/__/__/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_file.c.o
/tmp/nix-build-fluent-bit-3.2.2.drv-0/source/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_file.c:156:25: error: use of undeclared identifier 'UTIME_NOW'
        ts[0].tv_nsec = UTIME_NOW;
                        ^
/tmp/nix-build-fluent-bit-3.2.2.drv-0/source/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_file.c:162:25: error: use of undeclared identifier 'UTIME_OMIT'
        ts[0].tv_nsec = UTIME_OMIT;
                        ^
/tmp/nix-build-fluent-bit-3.2.2.drv-0/source/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_file.c:166:25: error: use of undeclared identifier 'UTIME_NOW'
        ts[1].tv_nsec = UTIME_NOW;
                        ^
/tmp/nix-build-fluent-bit-3.2.2.drv-0/source/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_file.c:172:25: error: use of undeclared identifier 'UTIME_OMIT'
        ts[1].tv_nsec = UTIME_OMIT;
                        ^
/tmp/nix-build-fluent-bit-3.2.2.drv-0/source/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_file.c:630:15: error: call to undeclared function 'futimens'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    int ret = futimens(handle, ts);
              ^
/tmp/nix-build-fluent-bit-3.2.2.drv-0/source/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_file.c:630:15: note: did you mean 'futimes'?
/nix/store/6fb3yzhx0dlhzjk8s1mwkmn505yqbmmb-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/time.h:190:5: note: 'futimes' declared here
int     futimes(int, const struct timeval *);
        ^
/tmp/nix-build-fluent-bit-3.2.2.drv-0/source/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_file.c:647:15: error: call to undeclared function 'utimensat'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    int ret = utimensat(handle, path, ts,
              ^
6 errors generated.
make[2]: *** [src/wasm/CMakeFiles/vmlib-static.dir/build.make:118: src/wasm/CMakeFiles/vmlib-static.dir/__/__/lib/wasm-micro-runtime-WAMR-1.3.0/core/shared/platform/common/posix/posix_file.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:7373: src/wasm/CMakeFiles/vmlib-static.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```

This might be due to the default `apple-sdk` version being lower for `x86_64-darwin` than `aarch64-darwin`.

https://nixos.org/manual/nixpkgs/stable/#sec-darwin-troubleshooting-picking-sdk-version

I'm ambivalent on whether this is important given Apple transitioned to ARM completely. I don't see any specific guarantees on macOS arch + version compatibility from fluent-bit either. 3.2.3 also seems to only have `aarch64-darwin` builds now, so it looks like they dropped `x86_64-darwin`.

https://packages.fluentbit.io/macos/

If someone using fluent-bit on `x86_64-darwin` cares, please test if specifying an explicit `apple-sdk` version (e.g. `apple-sdk_11`) works locally and comment. Otherwise, I'm just going to stick with the default.
