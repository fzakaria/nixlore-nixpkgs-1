From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Wed, 09 Apr 2025 00:59:58 +0000
Message-ID: <397233.c2787986078@nixpkgs.nixlore.dev>
In-Reply-To: <397233@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#issuecomment-2787986078
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to quickly test; didn't seem like `__darwinAllowLocalNetworking` did anything, but relaxing the sandbox changed the error (maybe related: https://github.com/NixOS/nix/issues/12698):

```
$ nix build --option sandbox relaxed ./nixpkgs#python3Packages.vl-convert-python
error: builder for '/nix/store/hzdhwz73n33fq1y8j8715cqbfk1s71zz-python3.12-vl-convert-python-1.7.0.drv' failed with exit code 1;
       last 25 log lines:
       >   include/ffi.h:322:93: note: 'ffi_java_ptrarray_to_raw' has been explicitly marked deprecated here
       >     322 | void ffi_java_ptrarray_to_raw (ffi_cif *cif, void **args, ffi_java_raw *raw) __attribute__((deprecated));
       >         |                                                                                             ^
       >   2 warnings generated.
       >   Warning: supplying the --target arm64-apple-darwin != aarch64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       >   Warning: supplying the --target arm64-apple-darwin != aarch64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       >   Warning: supplying the --target arm64-apple-darwin != aarch64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       >   Warning: supplying the --target arm64-apple-darwin != aarch64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       >   /private/tmp/nix-build-python3.12-vl-convert-python-1.7.0.drv-0/sysv-a7866c.s:27:2: error: invalid CFI advance_loc expression
       >    .cfi_def_cfa x1, 40;
       >    ^
       >   /private/tmp/nix-build-python3.12-vl-convert-python-1.7.0.drv-0/sysv-a7866c.s:188:2: error: invalid CFI advance_loc expression
       >    .cfi_adjust_cfa_offset (8*2 + (8 * 16 + 8 * 8) + 64)
       >    ^
       >   make[2]: *** [Makefile:1296: src/aarch64/sysv.lo] Error 1
       >   make[1]: *** [Makefile:1397: install-recursive] Error 1
       >   make: *** [Makefile:3158: install] Error 2
       >
       >   thread 'main' panicked at /private/tmp/nix-build-python3.12-vl-convert-python-1.7.0.drv-0/vl-convert-python-1.7.0-vendor/libffi-sys-2.3.0/build/common.rs:8:5:
       >   Building libffi
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_ENVIRONMENT_SIGNATURE="cpython-3.12-64bit" PYO3_PYTHON="/nix/store/3p3agnh4792y8bgjp0s8xx5bym1ahpks-python3-3.12.9/bin/python3.12" PYTHON_SYS_EXECUTABLE="/nix/store/3p3agnh4792y8bgjp0s8xx5bym1ahpks-python3-3.12.9/bin/python3.12" "cargo" "rustc" "--jobs" "16" "--target" "aarch64-apple-darwin" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/private/tmp/nix-build-python3.12-vl-convert-python-1.7.0.drv-0/source/vl-convert-python/Cargo.toml" "--release" "--lib" "--" "-C" "link-arg=-undefined" "-C" "link-arg=dynamic_lookup" "-C" "link-args=-Wl,-install_name,@rpath/vl_convert.abi3.so" "-C" "strip=symbols"`
       For full logs, run 'nix log /nix/store/hzdhwz73n33fq1y8j8715cqbfk1s71zz-python3.12-vl-convert-python-1.7.0.drv'.
```
