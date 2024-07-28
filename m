From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.20.15 -> 1.5.0
Date: Sun, 28 Jul 2024 17:29:59 +0000
Message-ID: <329226.c2254588825@nixpkgs.nixlore.dev>
In-Reply-To: <329226@nixpkgs.nixlore.dev>
References: <329226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329226#issuecomment-2254588825
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading to polars 1.3.0 and trying to compile it now results in the following error:

```
   Compiling polars-sql v0.41.3 (/build/source/crates/polars-sql)
error[E0599]: no variant or associated item named `Titlecase` found for enum `StringFunction` in the current scope
   --> py-polars/src/lazyframe/visitor/expr_nodes.rs:890:37
    |
890 |                     StringFunction::Titlecase => {
    |                                     ^^^^^^^^^ variant or associated item not found in `StringFunction`

For more information about this error, try `rustc --explain E0599`.
error: could not compile `py-polars` (lib) due to 1 previous error
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO "cargo" "rustc" "--jobs" "12" "--features" "all" "--no-default-features" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/py-polars/Cargo.toml" "--release" "--lib" "--" "-C" "link-arg=-s"`
error: builder for '/nix/store/h78cgbmic5xn1nhmmp10v91qxd24nfm5-python3.12-polars-1.3.0.drv' failed with exit code 1;
       last 25 log lines:
       >    Compiling polars-error v0.41.3 (/build/source/crates/polars-error)
       >    Compiling git2 v0.19.0
       >    Compiling zstd v0.13.2
       >    Compiling built v0.7.4
       >    Compiling py-polars v1.3.0 (/build/source/py-polars)
       >    Compiling polars-row v0.41.3 (/build/source/crates/polars-row)
       >    Compiling polars-json v0.41.3 (/build/source/crates/polars-json)
       >    Compiling polars-parquet v0.41.3 (/build/source/crates/polars-parquet)
       >    Compiling polars-ffi v0.41.3 (/build/source/crates/polars-ffi)
       >    Compiling polars-time v0.41.3 (/build/source/crates/polars-time)
       >    Compiling polars-io v0.41.3 (/build/source/crates/polars-io)
       >    Compiling polars-expr v0.41.3 (/build/source/crates/polars-expr)
       >    Compiling polars-mem-engine v0.41.3 (/build/source/crates/polars-mem-engine)
       >    Compiling polars-sql v0.41.3 (/build/source/crates/polars-sql)
       > error[E0599]: no variant or associated item named `Titlecase` found for enum `StringFunction` in the current scope
       >    --> py-polars/src/lazyframe/visitor/expr_nodes.rs:890:37
       >     |
       > 890 |                     StringFunction::Titlecase => {
       >     |                                     ^^^^^^^^^ variant or associated item not found in `StringFunction`
       >
       > For more information about this error, try `rustc --explain E0599`.
       > error: could not compile `py-polars` (lib) due to 1 previous error
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `env -u CARGO "cargo" "rustc" "--jobs" "12" "--features" "all" "--no-default-features" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/py-polars/Cargo.toml" "--release" "--lib" "--" "-C" "link-arg=-s"`
       For full logs, run 'nix log /nix/store/h78cgbmic5xn1nhmmp10v91qxd24nfm5-python3.12-polars-1.3.0.drv'.

```

Any ideas?
