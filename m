From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdf: 0.2.0 -> 0.3.0
Date: Sun, 02 Mar 2025 19:15:04 +0000
Message-ID: <386448.c2692865319@nixpkgs.nixlore.dev>
In-Reply-To: <386448@nixpkgs.nixlore.dev>
References: <386448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386448#issuecomment-2692865319
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! This works on x86_64-linux (strangely feels slightly slower than the previous version). But, it doesn't build on aarch64-darwin:

```
error: builder for '/nix/store/vq33d5mz8wy89m8dwfprsp61yw2qd1lx-tdf-0.3.0.drv' failed with exit code 101;
       last 25 log lines:
       >   4 warnings and 3 errors generated.
       >   make: *** [Makethird:169: /private/tmp/nix-build-tdf-0.3.0.drv-0/source/target/aarch64-apple-darwin/release/build/mupdf-sys-2ba2acd22de0b0e0/out/build/thirdparty/zlib/zutil.o] Error 1
       >   make: *** Waiting for unfinished jobs....
       >   Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       >   3 warnings generated.
       >   thirdparty/jbig2dec/jbig2.c:38:37: warning: unused parameter 'allocator' [-Wunused-parameter]
       >      38 | jbig2_default_alloc(Jbig2Allocator *allocator, size_t size)
       >         |                                     ^
       >   thirdparty/jbig2dec/jbig2.c:44:36: warning: unused parameter 'allocator' [-Wunused-parameter]
       >      44 | jbig2_default_free(Jbig2Allocator *allocator, void *p)
       >         |                                    ^
       >   thirdparty/jbig2dec/jbig2.c:50:39: warning: unused parameter 'allocator' [-Wunused-parameter]
       >      50 | jbig2_default_realloc(Jbig2Allocator *allocator, void *p, size_t size)
       >         |                                       ^
       >   thirdparty/jbig2dec/jbig2.c:74:27: warning: unused parameter 'data' [-Wunused-parameter]
       >      74 | jbig2_default_error(void *data, const char *msg, Jbig2Severity severity, uint32_t seg_idx)
       >         |                           ^
       >   29 warnings generated.
       >   21 warnings generated.
       >   4 warnings generated.
       >   23 warnings generated.
       >   30 warnings generated.
       >   thread 'main' panicked at /private/tmp/nix-build-tdf-0.3.0.drv-0/tdf-0.3.0-vendor/mupdf-sys-0.4.4/build.rs:219:9:
       >   Build error, exit code 2
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       For full logs, run 'nix log /nix/store/vq33d5mz8wy89m8dwfprsp61yw2qd1lx-tdf-0.3.0.drv'.
       ```
