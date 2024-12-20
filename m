From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeltachat: fix cross compilation
Date: Fri, 20 Dec 2024 15:26:50 +0000
Message-ID: <366694.r2517787448@nixpkgs.nixlore.dev>
In-Reply-To: <366694@nixpkgs.nixlore.dev>
References: <366694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366694#pullrequestreview-2517787448
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`pkgsCross.aarch64-multiplatform.libdeltachat` builds with this change, here's the error when building without this change:
```
error: builder for '/nix/store/9k58zssgdgp7w1rcidznj7g1zj7l99ch-libdeltachat-aarch64-unknown-linux-gnu-1.151.6.drv' failed with exit code 2;
       last 25 log lines:
       >   cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
       >   cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
       >   CRATE_CC_NO_DEFAULTS = None
       >   DEBUG = Some(false)
       >   CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2)
       >   cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
       >   CFLAGS_x86_64-unknown-linux-gnu = None
       >   cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
       >   CFLAGS_x86_64_unknown_linux_gnu = None
       >   cargo:rerun-if-env-changed=HOST_CFLAGS
       >   HOST_CFLAGS = None
       >   cargo:rerun-if-env-changed=CFLAGS
       >   CFLAGS = None
       >   cargo:warning=aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
       >
       >   --- stderr
       >
       >
       >   error occurred: Command "aarch64-unknown-linux-gnu-gcc" "-Os" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "include" "-I" "/build/source/build/target/release/build/ring-d3b45286680e820b/out" "-Wall" "-Wextra" "-fvisibility=hidden" "-std=c1x" "-Wall" "-Wbad-function-cast" "-Wcast-align" "-Wcast-qual" "-Wconversion" "-Wmissing-field-initializers" "-Wmissing-include-dirs" "-Wnested-externs" "-Wredundant-decls" "-Wshadow" "-Wsign-compare" "-Wsign-conversion" "-Wstrict-prototypes" "-Wundef" "-Wuninitialized" "-g3" "-DNDEBUG" "-o" "/build/source/build/target/release/build/ring-d3b45286680e820b/out/fad98b632b8ce3cc-curve25519.o" "-c" "crypto/curve25519/curve25519.c" with args aarch64-unknown-linux-gnu-gcc did not execute successfully (status code exit status: 1).
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       > make[2]: *** [CMakeFiles/lib_deltachat.dir/build.make:74: target/release/libdeltachat.so] Error 101
       > make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/lib_deltachat.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/9k58zssgdgp7w1rcidznj7g1zj7l99ch-libdeltachat-aarch64-unknown-linux-gnu-1.151.6.drv'.
```
Doesn't break native builds

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
