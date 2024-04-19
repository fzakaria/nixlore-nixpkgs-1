From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Fri, 19 Apr 2024 19:22:05 +0000
Message-ID: <304812.c2067160828@nixpkgs.nixlore.dev>
In-Reply-To: <304812@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#issuecomment-2067160828
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation fails currently, maybe an upstream issue? https://github.com/stalwartlabs/mail-server/issues/367

```
stalwart-mail>    Compiling rocksdb v0.22.0
stalwart-mail> error[E0425]: cannot find function `rocksdb_options_set_access_hint_on_compaction_start` in crate `ffi`
stalwart-mail>     --> /build/cargo-vendor-dir/rocksdb-0.22.0/src/db_options.rs:2859:18
stalwart-mail>      |
stalwart-mail> 2859 |             ffi::rocksdb_options_set_access_hint_on_compaction_start(self.inner, pattern as c_int);
stalwart-mail>      |                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ help: a function with a similar name exists: `rocksdb_options_set_disable_auto_compactions`
stalwart-mail>      |
stalwart-mail>     ::: /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-2214e19b22da12e9/out/bindings.rs:3:87016
stalwart-mail>      |
stalwart-mail> 3    | ...tern "C" { pub fn rocksdb_options_set_disable_auto_compactions (arg1 : * mut rocksdb_options_t , arg2 : libc :: c_int) ; } extern "C" ...
stalwart-mail>      |               ----------------------------------------------------------------------------------------------------------- similarly named function `rocksdb_options_set_disable_auto_compactions` defined here
stalwart-mail> For more information about this error, try `rustc --explain E0425`.
stalwart-mail> error: could not compile `rocksdb` (lib) due to 1 previous error
stalwart-mail> warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/fpdf1fxf48xi208djlrs54rqzpwlajsm-stalwart-mail-0.7.2.drv' failed with exit code 101;
       last 10 log lines:
       >      |                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ help: a function with a similar name exists: `rocksdb_options_set_disable_auto_compactions`
       >      |
       >     ::: /build/source/target/x86_64-unknown-linux-gnu/release/build/librocksdb-sys-2214e19b22da12e9/out/bindings.rs:3:87016
       >      |
       > 3    | ...tern "C" { pub fn rocksdb_options_set_disable_auto_compactions (arg1 : * mut rocksdb_options_t , arg2 : libc :: c_int) ; } extern "C" ...
       >      |               ----------------------------------------------------------------------------------------------------------- similarly named function `rocksdb_options_set_disable_auto_compactions` defined here
       >
       > For more information about this error, try `rustc --explain E0425`.
       > error: could not compile `rocksdb` (lib) due to 1 previous error
```
