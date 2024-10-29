From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscriptenPackages: fix zlib, add bzip2, libpng and freetype
Date: Tue, 29 Oct 2024 12:46:27 +0000
Message-ID: <284792.c2444115394@nixpkgs.nixlore.dev>
In-Reply-To: <284792@nixpkgs.nixlore.dev>
References: <284792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284792#issuecomment-2444115394
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zlib fails with:
```
/nix/store/9k64r7d8ma3zynv9sklagdcyrr3awb0w-emscripten-3.1.64/bin/emar rc libz.a adler32.o crc32.o deflate.o infback.o inffast.o inflate.o inftrees.o trees.o zutil.o compress.o uncompr.o gzclose.o gzlib.o gzread.o gzwrite.o
/nix/store/9k64r7d8ma3zynv9sklagdcyrr3awb0w-emscripten-3.1.64/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DNO_STRERROR -DNO_vsnprintf -DHAVE_HIDDEN  -o example example.o -L. libz.a
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/libnoexit.a... (this will be cached in "/build/zlib-1.3.1/.emscriptencache/sysroot/lib/wasm32-emscripten/libnoexit.a" for subsequent builds)
system_libs:INFO: compiled 1 inputs in 0.16s
cache:INFO:  - ok
cache:INFO: generating system asset: symbol_lists/1bc65fd31703c1e9a642463ba6c1a8e69e6ffe0d.json... (this will be cached in "/build/zlib-1.3.1/.emscriptencache/symbol_lists/1bc65fd31703c1e9a642463ba6c1a8e69e6ffe0d.json" for subsequent builds)
cache:INFO:  - ok
Unknown option '--no-stack-ir'
emcc: error: '/nix/store/0r528sc9kch9qkq6bg31v8lpricsfq6z-binaryen-118/bin/wasm-opt --strip-target-features --post-emscripten -O3 --low-memory-unused --zero-filled-memory --pass-arg=directize-initial-contents-immutable --no-stack-ir example.wasm -o example.wasm --mvp-features --enable-multivalue --enable-mutable-globals --enable-reference-types --enable-sign-ext' failed (returned 1)
make: *** [Makefile:285: example] Error 1
emmake: error: 'make' failed (returned 2)
```
bzip2 builds. Others depend on zlib.
