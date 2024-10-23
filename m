From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 21:26:28 +0000
Message-ID: <350654.c2433494918@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2433494918
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maturin build breaks macos though:

nix-build output on mac M2
```
building '/nix/store/x253g8b6j0g8r71sd5iy4svxz9j9n4jc-python3.12-ruff-0.7.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/7c25z0ywdmn6nb7fac02wsa30h7xwka0-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/scripts/update_schemastore.py
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing maturinBuildHook
maturinBuildHook flags: --jobs=5 --offline --target aarch64-apple-darwin --manylinux off --strip --release --out /private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/dist
🍹 Building a mixed python/rust project
🔗 Found bin bindings
📡 Using build options bindings from pyproject.toml
   Compiling proc-macro2 v1.0.87
   Compiling unicode-ident v1.0.13
   Compiling libc v0.2.159
   Compiling cfg-if v1.0.0
   Compiling serde v1.0.210
   Compiling memchr v2.7.4
   Compiling once_cell v1.20.2
   Compiling log v0.4.22
   Compiling bitflags v2.6.0
   Compiling aho-corasick v1.1.3
   Compiling regex-syntax v0.8.5
   Compiling getrandom v0.2.14
   Compiling rand_core v0.6.4
   Compiling quote v1.0.37
   Compiling syn v2.0.79
   Compiling ppv-lite86 v0.2.17
   Compiling rand_chacha v0.3.1
   Compiling siphasher v0.3.11
   Compiling phf_shared v0.11.2
   Compiling rand v0.8.5
   Compiling regex-automata v0.4.8
   Compiling autocfg v1.2.0
   Compiling either v1.11.0
   Compiling phf_generator v0.11.2
   Compiling crossbeam-utils v0.8.19
   Compiling phf_codegen v0.11.2
   Compiling ryu v1.0.17
   Compiling itoa v1.0.11
   Compiling version_check v0.9.4
   Compiling rustversion v1.0.15
   Compiling regex v1.11.0
   Compiling bstr v1.10.0
   Compiling ahash v0.8.11
   Compiling serde_derive v1.0.210
   Compiling ruff_text_size v0.0.0 (/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/crates/ruff_text_size)
   Compiling tinyvec_macros v0.1.1
   Compiling itertools v0.13.0
   Compiling ruff_source_file v0.0.0 (/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/crates/ruff_source_file)
   Compiling tinyvec v1.6.0
   Compiling globset v0.4.15
   Compiling zerocopy v0.7.32
   Compiling rustix v0.38.37
   Compiling unicode-normalization v0.1.24
   Compiling ruff_python_trivia v0.0.0 (/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/crates/ruff_python_trivia)
   Compiling filetime v0.2.25
   Compiling errno v0.3.8
   Compiling unicode-width v0.1.13
   Compiling Inflector v0.11.4
   Compiling heck v0.5.0
   Compiling is-macro v0.3.6
   Compiling getopts v0.2.21
   Compiling ruff_macros v0.0.0 (/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/crates/ruff_macros)
   Compiling phf v0.11.2
   Compiling hashbrown v0.14.5
   Compiling thiserror v1.0.64
   Compiling rustc-hash v2.0.0
   Compiling glob v0.3.1
   Compiling utf8parse v0.2.1
   Compiling seahash v4.1.0
   Compiling static_assertions v1.1.0
   Compiling ruff_cache v0.0.0 (/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/crates/ruff_cache)
   Compiling unicode_names2_generator v1.3.0
   Compiling castaway v0.2.3
   Compiling thiserror-impl v1.0.64
   Compiling compact_str v0.8.0
   Compiling unicode_names2 v1.3.0
   Compiling tracing-attributes v0.1.27
error: linking with `/nix/store/22a6p8311lg3z4ksrjbj018i7z3vgkva-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
  |
  = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/ybnf7k6i9p244bbhsbxizqk65z58cwyr-python3-3.12.6/bin:/nix/store/rv8pqawfpf9wbgg9nxjg47kddsvb38vc-python3.12-wheel-0.43.0/bin:/nix/store/7frmm0va5lnl3yb4j4rzi86a1fm0qp7i-maturin-1.7.1/bin:/nix/store/wfgkbz56pqkaqasw4kfdb8nisss2xg3d-cargo-1.81.0/bin:/nix/store/nq5jqmrb3iswdp5kkrfacmv0j3vq9rzb-rustc-wrapper-1.81.0/bin:/nix/store/22a6p8311lg3z4ksrjbj018i7z3vgkva-clang-wrapper-16.0.6/bin:/nix/store/arqjq1nskg65clyh1zy8fm21jr7cypq2-clang-16.0.6/bin:/nix/store/b7j95xd7yccclshfln10k843q2qf20yg-coreutils-9.5/bin:/nix/store/jl7sl8zp6bnz3xwc52lgx8jra9603r69-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/4fi7g2k047ww3nisa8qwsjagfavmpw9n-cctools-binutils-darwin-1010.6/bin:/nix/store/b7j95xd7yccclshfln10k843q2qf20yg-coreutils-9.5/bin:/nix/store/q8pjl22r3x66x6dlk8w36a7axjlyl3rn-findutils-4.10.0/bin:/nix/store/xb5jrhn226vpndfixnqhbkff3sqwhiw7-diffutils-3.10/bin:/nix/store/8yjj9w5ay33pb741sr2mcfszmsvzbqaz-gnused-4.9/bin:/nix/store/dxqp89x3g9z721ic4ddis07hwxqafn86-gnugrep-3.11/bin:/nix/store/x8lyh3242pz9f999dlkig668j3pfb6zm-gawk-5.2.2/bin:/nix/store/d24cyixkbbz680shw069dqn5fdhvpzxi-gnutar-1.35/bin:/nix/store/d5028hwgjz112d164lf94lmlww2151i0-gzip-1.13/bin:/nix/store/1k5mmm311jdpjyi94zcl7cw15q3q69xl-bzip2-1.0.8-bin/bin:/nix/store/xqd18p6bfh63xgy6r27ryj43m05sygfd-gnumake-4.4.1/bin:/nix/store/0w0hhy7rmn5xisasdr4v4p958x114sj1-bash-5.2p32/bin:/nix/store/bspfv8ak9zyjv5dy1nynvd268jr49fnd-patch-2.7.6/bin:/nix/store/hnz3h40dw9bm1fwkvfff0fgrk4vd0w07-xz-5.6.2-bin/bin:/nix/store/ywgblj4h10dn29vybj07vn207i5azagh-file-5.45/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/22a6p8311lg3z4ksrjbj018i7z3vgkva-clang-wrapper-16.0.6/bin/cc" "-arch" "arm64" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/rustcjV6viS/symbols.o" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/build/unicode_names2-81b10bc2561ad6f8/build_script_build-81b10bc2561ad6f8.build_script_build.eeacb4e67d625fe2-cgu.0.rcgu.o" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/build/unicode_names2-81b10bc2561ad6f8/build_script_build-81b10bc2561ad6f8.8m2e99av4unafv5gb4w63wrtz.rcgu.o" "-L" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps" "-L" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/libunicode_names2_generator-ecb9a52c581a6cdd.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/libphf_codegen-1617eb957f88870c.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/libphf_generator-d809080e0595c790.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/libphf_shared-e43610e7a5e9b79e.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/libsiphasher-007ddb30e6a3d1e8.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/librand-d3f53ed85793eb65.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/librand_chacha-e4d841ebe5fa120d.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/libppv_lite86-250aa2c3572a71a8.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/librand_core-18e9c727f201c6f0.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/libgetrandom-911918ef7f3d4b0e.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/liblibc-08118d1f8252280c.rlib" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/deps/libcfg_if-d7abf4e1f8b9e028.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libstd-238a1fe0bd220b21.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libpanic_unwind-4860cb56bff143b3.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libobject-01b08817e2efa9d8.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libmemchr-c3e564c28febc15d.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line-477684973b10187e.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libgimli-ca8723559bf34e7d.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_demangle-833633bf7783a448.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libstd_detect-e3f9258e4d04637e.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libhashbrown-1778b2d92be4308c.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_alloc-1fa1c0cfed5d786c.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libminiz_oxide-a5cd33dbf0e0645e.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libadler-44cf4ff61c19cf5c.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libunwind-02f42cebbd614467.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libcfg_if-6de5e8a002edcdc3.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/liblibc-6b3b70757391fc59.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/liballoc-9499ec0d7bb76a39.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_core-4bde55b69ef781ca.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libcore-744c928367290dda.rlib" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-3ac3de9bc44e4651.rlib" "-lc" "-lm" "-liconv" "-lSystem" "-lc" "-lm" "-L" "/nix/store/rgd8c9c4d3j1aqdd8mbvq1ll2kcpzmrd-rustc-1.81.0/lib/rustlib/aarch64-apple-darwin/lib" "-o" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/target/release/build/unicode_names2-81b10bc2561ad6f8/build_script_build-81b10bc2561ad6f8" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: ld: library not found for -liconv
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)


error: could not compile `unicode_names2` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO "cargo" "rustc" "--jobs" "5" "--target" "aarch64-apple-darwin" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/private/tmp/nix-build-python3.12-ruff-0.7.0.drv-0/source/crates/ruff/Cargo.toml" "--release" "--bin" "ruff" "--" "-C" "strip=symbols"`
```
