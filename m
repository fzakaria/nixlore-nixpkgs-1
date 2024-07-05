From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Fri, 05 Jul 2024 21:19:00 +0000
Message-ID: <320432.c2211422193@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2211422193
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rustc> error: failed to run custom build command for `profiler_builtins v0.0.0 (/build/rustc-1.78.0-src/library/profiler_builtins)`
rustc>
rustc> Caused by:
rustc>   process didn't exit successfully: `/build/rustc-1.78.0-src/build/aarch64-unknown-linux-gnu/stage2-std/release/build/profiler_builtins-0d5a800c8b24bf7d/build-script-build` (exit status: 1)
rustc>   --- stdout
rustc>   cargo:rerun-if-env-changed=LLVM_PROFILER_RT_LIB
rustc>   TARGET = Some("wasm32-unknown-unknown")
rustc>   OPT_LEVEL = Some("3")
rustc>   HOST = Some("aarch64-unknown-linux-gnu")
rustc>   cargo:rerun-if-env-changed=CC_wasm32-unknown-unknown
rustc>   CC_wasm32-unknown-unknown = None
rustc>   cargo:rerun-if-env-changed=CC_wasm32_unknown_unknown
rustc>   CC_wasm32_unknown_unknown = Some("aarch64-unknown-linux-gnu-clang")
rustc>   cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
rustc>   CRATE_CC_NO_DEFAULTS = None
rustc>   DEBUG = Some("false")
rustc>   cargo:rerun-if-env-changed=CFLAGS_wasm32-unknown-unknown
rustc>   CFLAGS_wasm32-unknown-unknown = None
rustc>   cargo:rerun-if-env-changed=CFLAGS_wasm32_unknown_unknown
rustc>   CFLAGS_wasm32_unknown_unknown = Some("-ffunction-sections -fdata-sections -fPIC --target=wasm32-unknown-unknown")
rustc>   cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
rustc>   cargo:warning=../../src/llvm-project/compiler-rt/lib/profile/InstrProfilingPlatformOther.c:92:50: error: use of undeclared identifier 'BitmapFirst'; did you mean 'DataFirst'?
rustc>   cargo:warning=   92 | char *__llvm_profile_begin_bitmap(void) { return BitmapFirst; }
rustc>   cargo:warning=      |                                                  ^~~~~~~~~~~
rustc>   cargo:warning=      |                                                  DataFirst
rustc>   cargo:warning=../../src/llvm-project/compiler-rt/lib/profile/InstrProfilingPlatformOther.c:19:35: note: 'DataFirst' declared here
rustc>   cargo:warning=   19 | static const __llvm_profile_data *DataFirst = NULL;
rustc>   cargo:warning=      |                                   ^
rustc>   cargo:warning=../../src/llvm-project/compiler-rt/lib/profile/InstrProfilingPlatformOther.c:92:50: warning: incompatible pointer types returning 'const __llvm_profile_data *' (aka 'const struct __llvm_profile_data *') from a function with result type 'char *' [-Wincompatible-pointer-types]
rustc>   cargo:warning=   92 | char *__llvm_profile_begin_bitmap(void) { return BitmapFirst; }
rustc>   cargo:warning=      |                                                  ^~~~~~~~~~~
rustc>   cargo:warning=../../src/llvm-project/compiler-rt/lib/profile/InstrProfilingPlatformOther.c:94:48: error: use of undeclared identifier 'BitmapLast'; did you mean 'DataLast'?
rustc>   cargo:warning=   94 | char *__llvm_profile_end_bitmap(void) { return BitmapLast; }
rustc>   cargo:warning=      |                                                ^~~~~~~~~~
rustc>   cargo:warning=      |                                                DataLast
rustc>   cargo:warning=../../src/llvm-project/compiler-rt/lib/profile/InstrProfilingPlatformOther.c:20:35: note: 'DataLast' declared here
rustc>   cargo:warning=   20 | static const __llvm_profile_data *DataLast = NULL;
rustc>   cargo:warning=      |                                   ^
rustc>   cargo:warning=../../src/llvm-project/compiler-rt/lib/profile/InstrProfilingPlatformOther.c:94:48: warning: incompatible pointer types returning 'const __llvm_profile_data *' (aka 'const struct __llvm_profile_data *') from a function with result type 'char *' [-Wincompatible-pointer-types]
rustc>   cargo:warning=   94 | char *__llvm_profile_end_bitmap(void) { return BitmapLast; }
rustc>   cargo:warning=      |                                                ^~~~~~~~~~
rustc>   cargo:warning=2 warnings and 2 errors generated.
rustc>
rustc>   --- stderr
```
Progress, idk what this compiler-rt problem is though.
