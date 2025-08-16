From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscriptenPackages.zlib is broken again
Date: Sat, 16 Aug 2025 14:27:47 +0000
Message-ID: <339349.c3193706069@nixpkgs.nixlore.dev>
In-Reply-To: <339349@nixpkgs.nixlore.dev>
References: <339349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339349#issuecomment-3193706069
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be still broken to me in current master, in that if I do:
```
nix shell github:NixOS/nixpkgs#emscriptenPackages.zlib
```
I get
```
error: builder for '/nix/store/inn5p5fammjsdriz9vxb151a9bkfplzn-emscripten-zlib-1.3.1.drv' failed with exit code 1;
       last 25 log lines:
...
       > /nix/store/y6skym3k4gb0wvvpz6771h39lc4j2jcp-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzwrite.o gzwrite.c
       > /nix/store/y6skym3k4gb0wvvpz6771h39lc4j2jcp-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o libz.so.1.3.1 adler32.lo crc32.lo deflate.lo infback.lo inffast.lo inflate.lo inftrees.lo trees.lo zutil.lo compress.lo uncompr.lo gzclose.lo gzlib.lo gzread.lo gzwrite.lo  -lc
       > emcc: warning: object file output extension (.so) used for non-object output.  If you meant to build an object file please use `-c, `-r`, or `-shared` [-Wemcc]
       > rm -f libz.so libz.so.1
       > ln -s libz.so.1.3.1 libz.so
       > ln -s libz.so.1.3.1 libz.so.1
       > /nix/store/y6skym3k4gb0wvvpz6771h39lc4j2jcp-emscripten-4.0.12/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o examplesh example.o  -L. libz.so.1.3.1
       > wasm-ld: error: unknown file type: libz.so.1.3.1
       > emcc: error: '/nix/store/fg3ziw85pp574djwkwykjr8mj5wk24x0-emscripten-llvm-4.0.12/bin/wasm-ld -o examplesh.wasm example.o -L. libz.so.1.3.1 -L/build/zlib-1.3.1/.emscriptencache/sysroot/lib/wasm32-emscripten -L/nix/store/y6skym3k4gb0wvvpz6771h39lc4j2jcp-emscripten-4.0.12/share/emscripten/src/lib -lGL-getprocaddr -lal -lhtml5 -lstubs -lnoexit -lc -ldlmalloc -lcompiler_rt -lc++-noexcept -lc++abi-noexcept -lsockets -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr /build/tmphkxd_p7flibemscripten_js_symbols.so --strip-debug --export=_emscripten_stack_alloc --export=__wasm_call_ctors --export=emscripten_stack_get_current --export=_emscripten_stack_restore --export-if-defined=__start_em_asm --export-if-defined=__stop_em_asm --export-if-defined=__start_em_lib_deps --export-if-defined=__stop_em_lib_deps --export-if-defined=__start_em_js --export-if-defined=__stop_em_js --export-if-defined=main --export-if-defined=__main_argc_argv --export-table -z stack-size=65536 --no-growable-memory --initial-heap=16777216 --no-entry --table-base=1 --global-base=1024' failed (returned 1)
       > make: *** [Makefile:291: examplesh] Error 1
       > emmake: error: 'make' failed (returned 2)
       > 
...
```
