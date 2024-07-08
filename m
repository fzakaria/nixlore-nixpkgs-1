From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.5.0 -> 0.5.1
Date: Mon, 08 Jul 2024 15:13:32 +0000
Message-ID: <324823.c2214410426@nixpkgs.nixlore.dev>
In-Reply-To: <324823@nixpkgs.nixlore.dev>
References: <324823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324823#issuecomment-2214410426
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with:
```
thread 'main' panicked at cargo-auditable/src/collect_audit_data.rs:77:9:
cargo metadata failure: warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
error: Package `ruff_python_ast v0.0.0 (/build/source/crates/ruff_python_ast)` does not have feature `schemars`. It has an optional dependency with that name, but that dependency us>

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `ruff_python_formatter` (bin "ruff_python_formatter")
```

However, running the exact same build command:
```
CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/cc \
CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/c++ \
CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/cc \
CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu \
HOST_CC=/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/cc \
HOST_CXX=/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/c++ \
cargo build -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
```
from the `nix-build -A ruff.src` folder **works perfectly fine**.

## Note:
- I manually added `--target-dir /tmp/ruff-target` to the build command because we can't write in the nix store
- This was executed from `nix-shell -p rust-jemalloc-sys`, the only dependency for this package

## Bisect

I have bisected this error to the following commit:
https://github.com/astral-sh/ruff/commit/5109b50bb3847738eeb209352cf26bda392adf62


What could be wrong here ? Is it an upstream issue ? How should I report this to them ?
