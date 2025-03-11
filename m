From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removing 1Mb worth of Cargo lock (test pr)
Date: Tue, 11 Mar 2025 20:56:20 +0000
Message-ID: <389062.c2715689875@nixpkgs.nixlore.dev>
In-Reply-To: <389062@nixpkgs.nixlore.dev>
References: <389062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389062#issuecomment-2715689875
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsql-ffi` seems to not build on aarch64-darwin because it assumes an [x86](https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html) target with the `-maes` flag?

sqld
```console
sqld> warning: libsql-ffi@0.3.0: CC_var_name=CC_aarch64_apple_darwin
sqld> error: failed to run custom build command for `libsql-ffi v0.3.0 (/private/tmp/nix-build-sqld-0.24.18.drv-0/source/libsql-ffi)`
sqld>
sqld> Caused by:
sqld>   process didn't exit successfully: `/private/tmp/nix-build-sqld-0.24.18.drv-0/source/target/release/build/libsql-ffi-2c6da5cef7b5960b/build-script-build` (exit status: 101)
sqld>   --- stdout
sqld>   cargo:rustc-link-lib=framework=Security
sqld>   cargo:rerun-if-changed=bundled/src/sqlite3.c
sqld>   cargo:rerun-if-changed=/private/tmp/nix-build-sqld-0.24.18.drv-0/source/target/aarch64-apple-darwin/release/build/libsql-ffi-838f2e99ce019541/out/sqlite3mc/libsqlite3mc_static.a
sqld>   cargo:lib_dir=/private/tmp/nix-build-sqld-0.24.18.drv-0/source/target/aarch64-apple-darwin/release/build/libsql-ffi-838f2e99ce019541/out
sqld>   cargo:warning=CC_var_name=CC_aarch64_apple_darwin
sqld>   Running `cmake` with options: -DCMAKE_BUILD_TYPE=Release -DSQLITE3MC_STATIC=ON -DCODEC_TYPE=AES256 -DSQLITE3MC_BUILD_SHELL=OFF -DSQLITE_SHELL_IS_UTF8=OFF -DSQLITE_USER_AUTHENTICATION=OFF -DSQLITE_SECURE_DELETE=OFF -DSQLITE_ENABLE_COLUMN_METADATA=ON -DSQLITE_USE_URI=ON -DCMAKE_POSITION_INDEPENDENT_CODE=ON
sqld>   -- The C compiler identification is Clang 19.1.7
sqld>   -- The CXX compiler identification is Clang 19.1.7
sqld>   -- Detecting C compiler ABI info
sqld>   -- Detecting C compiler ABI info - done
sqld>   -- Check for working C compiler: /nix/store/x8j5wizxn1qwa0zj3a4rbmipigl614jv-clang-wrapper-19.1.7/bin/clang - skipped
sqld>   -- Detecting C compile features
sqld>   -- Detecting C compile features - done
sqld>   -- Detecting CXX compiler ABI info
sqld>   -- Detecting CXX compiler ABI info - done
sqld>   -- Check for working CXX compiler: /nix/store/x8j5wizxn1qwa0zj3a4rbmipigl614jv-clang-wrapper-19.1.7/bin/clang++ - skipped
sqld>   -- Detecting CXX compile features
sqld>   -- Detecting CXX compile features - done
sqld>   -- Configuring done (5.2s)
sqld>   -- Generating done (0.0s)
sqld>   -- Build files have been written to: /tmp/nix-build-sqld-0.24.18.drv-0/source/target/aarch64-apple-darwin/release/build/libsql-ffi-838f2e99ce019541/out/sqlite3mc
sqld>   [ 50%] Building C object CMakeFiles/sqlite3mc_static.dir/src/sqlite3mc.c.o
sqld>
sqld>   --- stderr
sqld>   Will build sqlite3mc_static as STATIC
sqld>   clang: warning: argument unused during compilation: '-msse4.2' [-Wunused-command-line-argument]
sqld>   clang: error: unsupported option '-maes' for target 'aarch64-apple-darwin'
```
`crossbeam-epoch` seems broken because it can't find [this file](https://github.com/crossbeam-rs/crossbeam/blob/master/no_atomic.rs)

solana-cli
```console
solana-cli> error: couldn't read /private/tmp/nix-build-solana-cli-1.18.26.drv-0/solana-cli-1.18.26-vendor/crossbeam-epoch-0.9.5/no_atomic.rs: No such file or directory (os error 2)
solana-cli>  --> /private/tmp/nix-build-solana-cli-1.18.26.drv-0/solana-cli-1.18.26-vendor/crossbeam-epoch-0.9.5/build.rs:5:1
solana-cli>   |
solana-cli> 5 | include!("no_atomic.rs");
solana-cli>   | ^^^^^^^^^^^^^^^^^^^^^^^^
solana-cli>   |
solana-cli>   = note: this error originates in the macro `include` (in Nightly builds, run with -Z macro-backtrace for more info)
solana-cli>
solana-cli> error: could not compile `crossbeam-epoch` (build script) due to 1 previous error
solana-cli> warning: build failed, waiting for other jobs to finish...
```
