From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emscriptenPackages.zlib is broken again
Date: Tue, 03 Sep 2024 21:04:32 +0000
Message-ID: <339349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339349
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to build the package, it fails like this.
```
/nix/store/382qi15s5wwf58lpqn1421a4z802pc7p-emscripten-3.1.51/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o libz.so.1.3.1 adler32.lo crc32.lo deflate.lo infback.lo inffast.lo inflate.lo inftrees.lo trees.lo zutil.lo compress.lo uncompr.lo gzclose.lo gzlib.lo gzread.lo gzwrite.lo  -lc 
emcc: warning: object file output extension (.so) used for non-object output.  If you meant to build an object file please use `-c, `-r`, or `-shared` [-Wemcc]
rm -f libz.so libz.so.1
ln -s libz.so.1.3.1 libz.so
ln -s libz.so.1.3.1 libz.so.1
/nix/store/382qi15s5wwf58lpqn1421a4z802pc7p-emscripten-3.1.51/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o examplesh example.o  -L. libz.so.1.3.1
wasm-ld: error: unknown file type: libz.so.1.3.1
emcc: error: '/nix/store/j7cqz2pnicxlvh5r5f6icdrxlw10w1w0-emscripten-llvm-3.1.51/bin/wasm-ld -o examplesh.wasm example.o -L. libz.so.1.3.1 -L/build/zlib-1.3.1/.emscriptencache/sysroot/lib/wasm32-emscripten -lGL -lal -lhtml5 -lstubs -lnoexit -lc -ldlmalloc -lcompiler_rt -lc++-noexcept -lc++abi-noexcept -lsockets -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr /build/tmpcmlmdghflibemscripten_js_symbols.so --strip-debug --export-if-defined=main --export-if-defined=__start_em_asm --export-if-defined=__stop_em_asm --export-if-defined=__start_em_lib_deps --export-if-defined=__stop_em_lib_deps --export-if-defined=__start_em_js --export-if-defined=__stop_em_js --export-if-defined=__main_argc_argv --export=stackSave --export=stackRestore --export=stackAlloc --export=__errno_location --export=__get_temp_ret --export=__set_temp_ret --export=__wasm_call_ctors --export-table -z stack-size=65536 --initial-memory=16777216 --max-memory=16777216 --no-entry --table-base=1 --global-base=1024' failed (returned 1)
make: *** [Makefile:291: examplesh] Error 1
emmake: error: 'make' failed (returned 2)
error: builder for '/nix/store/5810d97hg5sy5273qis7s52g4jn926x6-emscripten-zlib-1.3.1.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/382qi15s5wwf58lpqn1421a4z802pc7p-emscripten-3.1.51/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o libz.so.1.3.1 adler32.lo crc32.lo deflate.lo infback.lo inffast.lo inflate.lo inftrees.lo trees.lo zutil.lo compress.lo uncompr.lo gzclose.lo gzlib.lo gzread.lo gzwrite.lo  -lc
       > emcc: warning: object file output extension (.so) used for non-object output.  If you meant to build an object file please use `-c, `-r`, or `-shared` [-Wemcc]
       > rm -f libz.so libz.so.1
       > ln -s libz.so.1.3.1 libz.so
       > ln -s libz.so.1.3.1 libz.so.1
       > /nix/store/382qi15s5wwf58lpqn1421a4z802pc7p-emscripten-3.1.51/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o examplesh example.o  -L. libz.so.1.3.1
       > wasm-ld: error: unknown file type: libz.so.1.3.1
       > emcc: error: '/nix/store/j7cqz2pnicxlvh5r5f6icdrxlw10w1w0-emscripten-llvm-3.1.51/bin/wasm-ld -o examplesh.wasm example.o -L. libz.so.1.3.1 -L/build/zlib-1.3.1/.emscriptencache/sysroot/lib/wasm32-emscripten -lGL -lal -lhtml5 -lstubs -lnoexit -lc -ldlmalloc -lcompiler_rt -lc++-noexcept -lc++abi-noexcept -lsockets -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr /build/tmpcmlmdghflibemscripten_js_symbols.so --strip-debug --export-if-defined=main --export-if-defined=__start_em_asm --export-if-defined=__stop_em_asm --export-if-defined=__start_em_lib_deps --export-if-defined=__stop_em_lib_deps --export-if-defined=__start_em_js --export-if-defined=__stop_em_js --export-if-defined=__main_argc_argv --export=stackSave --export=stackRestore --export=stackAlloc --export=__errno_location --export=__get_temp_ret --export=__set_temp_ret --export=__wasm_call_ctors --export-table -z stack-size=65536 --initial-memory=16777216 --max-memory=16777216 --no-entry --table-base=1 --global-base=1024' failed (returned 1)
       > make: *** [Makefile:291: examplesh] Error 1
       > emmake: error: 'make' failed (returned 2)
       For full logs, run 'nix-store -l /nix/store/5810d97hg5sy5273qis7s52g4jn926x6-emscripten-zlib-1.3.1.drv'.
```

### Steps To Reproduce
```
nix-shell -p emscriptenPackages.zlib
```

### Expected behavior
The package builds and is available.

### Additional context
I think this has been broken for a while now...

Also this happened in the past, even though it was a different error I reckon: 
https://github.com/NixOS/nixpkgs/issues/170621

### Notify maintainers
@qknight

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.675.805a384895c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05, nixos-21.11-21.11, nixos-23.05-23.05, nixos-23.11-23.11, nixos-24.05-24.05, nixos-unstable, nixpkgs"`
 - channels(raskolnikov): `"nixpkgs"`
 - nixpkgs: `/home/raskolnikov/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339349
