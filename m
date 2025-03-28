From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdf: 0.2.0 -> 0.3.0
Date: Fri, 28 Mar 2025 10:42:53 +0000
Message-ID: <393925.c2760934994@nixpkgs.nixlore.dev>
In-Reply-To: <393925@nixpkgs.nixlore.dev>
References: <393925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393925#issuecomment-2760934994
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! 

This builds and runs on x86_64-linux.

This doesn't build on aarch64-darwin:
```
error: builder for '/nix/store/92ah6y4a3lzs3ix8n2g35jw2c62vmv0c-tdf-0.3.0.drv' failed with exit code 101;
       last 25 log lines:
       >   /nix/store/5qawh29l2yhzj0l9a7ybbb3nzwkpis4a-clang-wrapper-19.1.7/resource-root/include/__stddef_null.h:26:14: note: expanded from macro 'NULL'
       >      26 | #define NULL ((void*)0)
       >         |              ^
       >   thirdparty/zlib/zutil.c:135:22: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
       >     135 | const char * ZEXPORT zError(err)
       >         |                      ^
       >   thirdparty/zlib/zutil.c:307:22: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
       >     307 | voidpf ZLIB_INTERNAL zcalloc(opaque, items, size)
       >         |                      ^
       >   thirdparty/zlib/zutil.c:317:20: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
       >     317 | void ZLIB_INTERNAL zcfree(opaque, ptr)
       >         |                    ^
       >   4 warnings and 3 errors generated.
       >   2 warnings generated.
       >   make: *** [Makethird:169: /private/tmp/nix-build-tdf-0.3.0.drv-0/source/target/aarch64-apple-darwin/release/build/mupdf-sys-aadc0364b8408018/out/build/thirdparty/zlib/zutil.o] Error 1
       >   make: *** Waiting for unfinished jobs....
       >   3 warnings generated.
       >   29 warnings generated.
       >   23 warnings generated.
       >   21 warnings generated.
       >   30 warnings generated.
       >
       >   thread 'main' panicked at /private/tmp/nix-build-tdf-0.3.0.drv-0/tdf-0.3.0-vendor/mupdf-sys-0.4.4/build.rs:219:9:
       >   Build error, exit code 2
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       For full logs, run 'nix log /nix/store/92ah6y4a3lzs3ix8n2g35jw2c62vmv0c-tdf-0.3.0.drv'.
```
       
Adding zlib/zlib.dev produces the same errors as [in the last PR for this package](https://github.com/NixOS/nixpkgs/pull/386448#issuecomment-2692865319):
       
```
       error: builder for '/nix/store/0fs8zdl1aq479x5ifrlrfhamnx9cjg1x-tdf-0.3.0.drv' failed with exit code 101;
       last 25 log lines:
       >   3 warnings generated.
       >   Warning: supplying the --target arm64-apple-macosx != aarch64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       >   make: *** [Makethird:169: /private/tmp/nix-build-tdf-0.3.0.drv-0/source/target/aarch64-apple-darwin/release/build/mupdf-sys-aadc0364b8408018/out/build/thirdparty/zlib/zutil.o] Error 1
       >   make: *** Waiting for unfinished jobs....
       >   29 warnings generated.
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
       >   21 warnings generated.
       >   23 warnings generated.
       >   4 warnings generated.
       >   30 warnings generated.
       >
       >   thread 'main' panicked at /private/tmp/nix-build-tdf-0.3.0.drv-0/tdf-0.3.0-vendor/mupdf-sys-0.4.4/build.rs:219:9:
       >   Build error, exit code 2
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       For full logs, run 'nix log /nix/store/0fs8zdl1aq479x5ifrlrfhamnx9cjg1x-tdf-0.3.0.drv'.
```
       
I wonder if there's a way to pass in mupdf to prevent tdf from building the lib from source.
       
Also I think the license changed to AGPL.
