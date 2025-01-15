From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0-unstable-2024-09-09 -> 0-unstable-2025-01-14
Date: Wed, 15 Jan 2025 11:04:25 +0000
Message-ID: <373903.c2592359839@nixpkgs.nixlore.dev>
In-Reply-To: <373903@nixpkgs.nixlore.dev>
References: <373903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373903#issuecomment-2592359839
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still trying to understand why aarch64-darwin does not find cstddef. The `jobserver unavailable` message is a regression in gnumake44 and upstream pins gnumake43 because of that.
```
--- stderr
Trying to download prebuilt mozjs static library from Github Releases
cat: reconfigure.inputs: No such file or directory
WARNING: The value of LD is not used by this build system.
WARNING: When not building jemalloc, you need to build with --with-redist or set WIN32_REDIST_DIR.
Reticulating splines...
Finished reading 64 moz.build files in 0.04s
Read 0 gyp files in parallel contributing 0.00s to total wall time
Processed into 266 build config descriptors in 0.04s
RecursiveMake backend executed in 0.15s
  178 total backend files; 178 created; 0 updated; 0 unchanged; 0 deleted; 6 -> 38 Makefile
Total wall time: 0.26s; CPU time: 0.18s; Efficiency: 67%; Untracked: 0.03s
make[2]: warning: jobserver unavailable: using -j1.  Add '+' to parent make rule.
make[2]: warning: jobserver unavailable: using -j1.  Add '+' to parent make rule.
make[2]: warning: jobserver unavailable: using -j1.  Add '+' to parent make rule.
In file included from /private/tmp/nix-build-servo-0-unstable-2025-01-14.drv-0/cargo-vendor-dir/mozjs_sys-0.128.6-1/mozjs/intl/icu/source/common/bmpset.cpp:20:
In file included from /private/tmp/nix-build-servo-0-unstable-2025-01-14.drv-0/cargo-vendor-dir/mozjs_sys-0.128.6-1/mozjs/intl/icu/source/common/unicode/uniset.h:22:
/private/tmp/nix-build-servo-0-unstable-2025-01-14.drv-0/source/target/aarch64-apple-darwin/release/build/mozjs_sys-c5ce6a63fa6e8166/out/build/dist/include/unicode/unistr.h:35:10: fatal error: 'cstddef' file not found
   35 | #include <cstddef>
      |          ^~~~~~~~~
1 error generated.
make[4]: *** [/private/tmp/nix-build-servo-0-unstable-2025-01-14.drv-0/cargo-vendor-dir/mozjs_sys-0.128.6-1/mozjs/config/rules.mk:690: bmpset.o] Error 1
make[3]: *** [/private/tmp/nix-build-servo-0-unstable-2025-01-14.drv-0/cargo-vendor-dir/mozjs_sys-0.128.6-1/mozjs/config/recurse.mk:72: config/external/icu/common/target-objects] Error 2
make[2]: *** [/private/tmp/nix-build-servo-0-unstable-2025-01-14.drv-0/cargo-vendor-dir/mozjs_sys-0.128.6-1/mozjs/config/recurse.mk:34: compile] Error 2
make[1]: *** [/private/tmp/nix-build-servo-0-unstable-2025-01-14.drv-0/cargo-vendor-dir/mozjs_sys-0.128.6-1/mozjs/config/rules.mk:361: default] Error 2
make: *** [/private/tmp/nix-build-servo-0-unstable-2025-01-14.drv-0/cargo-vendor-dir/mozjs_sys-0.128.6-1/makefile.cargo:141: all] Error 2
thread 'main' panicked at /private/tmp/nix-build-servo-0-unstable-2025-01-14.drv-0/cargo-vendor-dir/mozjs_sys-0.128.6-1/build.rs:342:5:
assertion failed: result.success()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
