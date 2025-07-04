From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vl-convert-python
Date: Fri, 04 Jul 2025 00:56:01 +0000
Message-ID: <422253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422253
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

[vl-convert-python](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/vl-convert-python/default.nix) fails to build on systems other than aarch64-darwin.

Hydra Logs: https://hydra.nixos.org/search?query=vl-convert

Partial Logs (x86_64-linux):
```
...
   Compiling deno_webstorage v0.163.0
   Compiling deno_graph v0.81.3
   Compiling deno_canvas v0.37.0
   Compiling deno_emit v0.44.0
   Compiling deno_runtime v0.177.0
   Compiling vl-convert-rs v1.8.0 (/build/source/vl-convert-rs)
   Compiling vl-convert-python v1.8.0 (/build/source/vl-convert-python)
error: linking with `/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/cc" "-Wl,--version-script=/build/rustckLNTxN/list" "-Wl,--no-undefined-version" "-m64" "/build/rustckLNTxN/symbols.o" "<1 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/rustckLNTxN/{libpsm-a66d66c7077d983a.rlib,liblibz_sys-5c313b45a48b7aae.rlib,libring-51d03c7f898faf95.rlib,liblibsqlite3_sys-6793e58e0d280917.rlib,libv8-2f8c7387c82f2161.rlib}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-ldl" "-ldl" "-lffi" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/rustckLNTxN/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/gn_out/obj" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/psm-aac78ffcb2bf4f5d/out" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/libsqlite3-sys-3cb37ea8d6503e43/out" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-1796839935c3f3fb/out" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/libz-sys-655a39dfabd3e5b3/out/lib" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/libz-sys-655a39dfabd3e5b3/out/lib" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/libvl_convert.so" "-Wl,--gc-sections" "-shared" "-Wl,-z,relro,-z,now" "-Wl,--strip-all" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/release/deps/vl_convert.vl_convert.374fbf454c2a49ad-cgu.0.rcgu.o: warning: relocation against `_ZN4ring6pbkdf216PBKDF2_HMAC_SHA117h1f1dfbc7cc7a9f8eE' in read-only section `.text._ZN5tokio7runtime4task3raw4poll17hcba1b4fdf733b51fE'
          /nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/release/deps/vl_convert.vl_convert.374fbf454c2a49ad-cgu.0.rcgu.o: relocation R_X86_64_PC32 against undefined symbol `_ZN4ring6pbkdf216PBKDF2_HMAC_SHA117h1f1dfbc7cc7a9f8eE' can not be used when making a shared object; recompile with -fPIC
          /nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: final link failed: bad value
          collect2: error: ld returned 1 exit status
          

error: could not compile `vl-convert-python` (lib) due to 1 previous error
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_ENVIRONMENT_SIGNATURE="cpython-3.13-64bit" PYO3_PYTHON="/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13" PYTHON_SYS_EXECUTABLE="/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13" "cargo" "rustc" "--jobs" "24" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/vl-convert-python/Cargo.toml" "--release" "--lib" "--" "-C" "strip=symbols"`
```
and aarch64-linux:
```
...
   Compiling lz-str v0.2.1
   Compiling pythonize v0.25.0
   Compiling vl-convert-rs v1.8.0 (/build/source/vl-convert-rs)
   Compiling vl-convert-python v1.8.0 (/build/source/vl-convert-python)
error: linking with `/nix/store/290idwd3a9c2lyi5mzixyn5qrxmzihzn-gcc-wrapper-14.3.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/290idwd3a9c2lyi5mzixyn5qrxmzihzn-gcc-wrapper-14.3.0/bin/cc" "-Wl,--version-script=/build/rustcVdi9R2/list" "-Wl,--no-undefined-version" "/build/rustcVdi9R2/symbols.o" "<1 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/rustcVdi9R2/{libpsm-2d37c56ca2300e18.rlib,liblibz_sys-1a623e9e2471196c.rlib,libring-1f4e8e00bd67e880.rlib,liblibsqlite3_sys-790fc31e5952bd3d.rlib,libv8-062795b81b5292d6.rlib}.rlib" "<sysroot>/lib/rustlib/aarch64-unknown-linux-gnu/lib/{libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-ldl" "-ldl" "-lffi" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/rustcVdi9R2/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/gn_out/obj" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/build/psm-93ac3669b21ff56d/out" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/build/libsqlite3-sys-186f59ff74dd8a90/out" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-0afbdd805f9933be/out" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/build/libz-sys-987758c42281c60f/out/lib" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/build/libz-sys-987758c42281c60f/out/lib" "-L" "<sysroot>/lib/rustlib/aarch64-unknown-linux-gnu/lib" "-o" "/build/source/target/aarch64-unknown-linux-gnu/release/deps/libvl_convert.so" "-Wl,--gc-sections" "-shared" "-Wl,-z,relro,-z,now" "-Wl,--strip-all" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/5whsnz1hk7vfr5hf8fys1948gngdydhf-binutils-2.44/bin/ld: /build/source/target/aarch64-unknown-linux-gnu/release/deps/vl_convert.vl_convert.23dbcfae50f88904-cgu.0.rcgu.o: relocation R_AARCH64_ADR_PREL_PG_HI21 against symbol `_ZN4ring6pbkdf216PBKDF2_HMAC_SHA117haf2e6847b20de33aE' which may bind externally can not be used when making a shared object; recompile with -fPIC
          /build/source/target/aarch64-unknown-linux-gnu/release/deps/vl_convert.vl_convert.23dbcfae50f88904-cgu.0.rcgu.o: in function `tokio::runtime::task::raw::poll':
          vl_convert.23dbcfae50f88904-cgu.0:(.text._ZN5tokio7runtime4task3raw4poll17h6cb10811965ec96bE+0x178): dangerous relocation: unsupported relocation
          /nix/store/5whsnz1hk7vfr5hf8fys1948gngdydhf-binutils-2.44/bin/ld: /build/source/target/aarch64-unknown-linux-gnu/release/deps/vl_convert.vl_convert.23dbcfae50f88904-cgu.0.rcgu.o: relocation R_AARCH64_ADR_PREL_PG_HI21 against symbol `_ZN4ring6pbkdf216PBKDF2_HMAC_SHA117haf2e6847b20de33aE' which may bind externally can not be used when making a shared object; recompile with -fPIC
          /build/source/target/aarch64-unknown-linux-gnu/release/deps/vl_convert.vl_convert.23dbcfae50f88904-cgu.0.rcgu.o: in function `tokio::runtime::task::raw::poll':
          vl_convert.23dbcfae50f88904-cgu.0:(.text._ZN5tokio7runtime4task3raw4poll17hfe7bd2d07c78892dE+0x31c): dangerous relocation: unsupported relocation
          /nix/store/5whsnz1hk7vfr5hf8fys1948gngdydhf-binutils-2.44/bin/ld: /build/source/target/aarch64-unknown-linux-gnu/release/deps/vl_convert.vl_convert.23dbcfae50f88904-cgu.0.rcgu.o: relocation R_AARCH64_ADR_PREL_PG_HI21 against symbol `_ZN4ring6pbkdf216PBKDF2_HMAC_SHA117haf2e6847b20de33aE' which may bind externally can not be used when making a shared object; recompile with -fPIC
          /build/source/target/aarch64-unknown-linux-gnu/release/deps/vl_convert.vl_convert.23dbcfae50f88904-cgu.0.rcgu.o: in function `tokio::runtime::task::raw::poll':
          vl_convert.23dbcfae50f88904-cgu.0:(.text._ZN5tokio7runtime4task3raw4poll17h110d1cfe56c55546E+0x258): dangerous relocation: unsupported relocation
          /nix/store/5whsnz1hk7vfr5hf8fys1948gngdydhf-binutils-2.44/bin/ld: /build/source/target/aarch64-unknown-linux-gnu/release/deps/vl_convert.vl_convert.23dbcfae50f88904-cgu.0.rcgu.o: unrecognized relocation type 0x13b in section `.rodata..Lswitch.table._ZN5tokio7runtime4task3raw4poll17h6cb10811965ec96bE.rel'
          /nix/store/5whsnz1hk7vfr5hf8fys1948gngdydhf-binutils-2.44/bin/ld: is this version of the linker - (GNU Binutils) 2.44 - out of date ?
          /nix/store/5whsnz1hk7vfr5hf8fys1948gngdydhf-binutils-2.44/bin/ld: final link failed: bad value
          collect2: error: ld returned 1 exit status
          

error: could not compile `vl-convert-python` (lib) due to 1 previous error
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_ENVIRONMENT_SIGNATURE="cpython-3.13-64bit" PYO3_PYTHON="/nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/bin/python3.13" PYTHON_SYS_EXECUTABLE="/nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/bin/python3.13" "cargo" "rustc" "--jobs" "2" "--target" "aarch64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/vl-convert-python/Cargo.toml" "--release" "--lib" "--" "-C" "strip=symbols"`
```
### Steps to reproduce

`nix build .#python3Packages.vl-convert-python`

### Expected behaviour

Builds should succeed

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

N/A - See hydra logs at https://hydra.nixos.org/search?query=vl-convert

### Notify maintainers

@antonmosich - thanks for adding this package. I'd like to add [plantcv](https://github.com/danforthcenter/plantcv) which depends on it.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422253
