From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.1.18 -> 0.3.0
Date: Fri, 19 Jul 2024 13:44:28 +0000
Message-ID: <323788.c2239217673@nixpkgs.nixlore.dev>
In-Reply-To: <323788@nixpkgs.nixlore.dev>
References: <323788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2239217673
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the `--no-default-features` still leads to 
```
error: failed to run custom build command for `plotly_kaleido v0.9.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/plotly_kaleido-9082ffa9a1b2ab5c/build-script-build` (exit status: 101)
  --- stderr
  warning: `/build/cargo-vendor-dir/.cargo/config` is deprecated in favor of `config.toml`
  note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
  warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
  note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
      Updating crates.io index
  warning: spurious network error (3 tries remaining): [6] Couldn't resolve host name (Could not resolve host: index.crates.io)
  warning: spurious network error (2 tries remaining): [6] Couldn't resolve host name (Could not resolve host: index.crates.io)
  warning: spurious network error (1 tries remaining): [6] Couldn't resolve host name (Could not resolve host: index.crates.io)
  error: download of config.json failed

  Caused by:
    failed to download from `https://index.crates.io/config.json`

  Caused by:
    [6] Couldn't resolve host name (Could not resolve host: index.crates.io)
  thread 'main' panicked at /build/cargo-vendor-dir/plotly_kaleido-0.9.0/build.rs:123:10:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
```

Build command used: 
```
cargo build -j 12 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features
```
