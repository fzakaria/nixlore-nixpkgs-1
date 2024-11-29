From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various packages: use new darwin sdk pattern
Date: Fri, 29 Nov 2024 06:55:09 +0000
Message-ID: <358263.c2507194744@nixpkgs.nixlore.dev>
In-Reply-To: <358263@nixpkgs.nixlore.dev>
References: <358263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358263#issuecomment-2507194744
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
--------- Report for 'aarch64-darwin' ---------
8 packages marked as broken and skipped:
garage garage_0_8 garage_0_8_7 garage_0_9 garage_0_9_4 garage_1_0_1 garage_1_x ostree-rs-ext

1 package failed to build:
cargo-feature

14 packages built:
cargo-fuzz cargo-limit cargo-unfmt eza eza.man openpgp-card-tools python311Packages.cryptg python311Packages.cryptg.dist python312Packages.cryptg python312Packages.cryptg.dist reindeer sequoia-chameleon-gnupg tg-archive tg-archive.dist
```

```shell
   Compiling cargo-feature v0.7.0 (/private/tmp/nix-build-cargo-feature-0.7.0.drv-0/source)
    Finished `release` profile [optimized] target(s) in 23.95s
     Running unittests src/main.rs (target/aarch64-apple-darwin/release/deps/cargo_feature-52b54e20bf76986a)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/success.rs (target/aarch64-apple-darwin/release/deps/success-9ba3da29feae3382)

running 8 tests
test add_target_feature ... FAILED
test list_optional_deps_as_feature ... FAILED
test ui_not_exist ... ok
test list_features ... ok
test hypen_underline ... ok
test remove_feature ... ok
test default_add ... ok
test disable_default_features ... ok

failures:

---- add_target_feature stdout ----
thread 'add_target_feature' panicked at /private/tmp/nix-build-rustc-1.82.0.drv-0/rustc-1.82.0-src/library/core/src/ops/function.rs:250:5:
Unexpected failure.
code-255
stderr=```"Can\'t find package from metadata! please check package `test-lib-dep` is exists in manifest\n"```
command=`cd "tests/test-ws" && "/private/tmp/nix-build-cargo-feature-0.7.0.drv-0/source/target/aarch64-apple-darwin/release/cargo-feature" "feature" "-p" "test-lib-dep" "+test-lib" "--target=cfg(target_arch = \"wasm32\")"`
code=255
stdout=""
stderr="Can\'t find package from metadata! please check package `test-lib-dep` is exists in manifest\n"

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- list_optional_deps_as_feature stdout ----
thread 'list_optional_deps_as_feature' panicked at /private/tmp/nix-build-rustc-1.82.0.drv-0/rustc-1.82.0-src/library/core/src/ops/function.rs:250:5:
Unexpected failure.
code-255
stderr=```"Can\'t find package from metadata! please check package `test_lib_dep` is exists in manifest\n"```
command=`cd "tests/test-ws" && "/private/tmp/nix-build-cargo-feature-0.7.0.drv-0/source/target/aarch64-apple-darwin/release/cargo-feature" "feature" "-p" "test_lib_dep"`
code=255
stdout=""
stderr="Can\'t find package from metadata! please check package `test_lib_dep` is exists in manifest\n"



failures:
    add_target_feature
    list_optional_deps_as_feature

test result: FAILED. 6 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.66s

error: test failed, to rerun pass `--test success`
```
