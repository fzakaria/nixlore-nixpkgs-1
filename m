From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Thu, 06 Feb 2025 17:26:47 +0000
Message-ID: <376427.r2599414465@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#pullrequestreview-2599414465
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`cargo-lambda` failed for me but it also fails on master (I have sandbox enabled)
```

test test::test_download_example ... FAILED
test test::test_download_example_with_cache ... FAILED

failures:

---- test::test_download_example stdout ----
thread '<unnamed>' panicked at /private/tmp/nix-build-cargo-lambda-1.6.3.drv-1/cargo-lambda-1.6.3-vendor/hyper-0.14.32/src/server/server.rs:81:13:
error binding to 127.0.0.1:0: error creating server listener: Operation not permitted (os error 1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread 'test::test_download_example' panicked at /private/tmp/nix-build-cargo-lambda-1.6.3.drv-1/cargo-lambda-1.6.3-vendor/httpmock-0.7.0/src/api/server.rs:301:37:
Cannot get server address: RecvError(())

---- test::test_download_example_with_cache stdout ----
thread '<unnamed>' panicked at /private/tmp/nix-build-cargo-lambda-1.6.3.drv-1/cargo-lambda-1.6.3-vendor/hyper-0.14.32/src/server/server.rs:81:13:
error binding to 127.0.0.1:0: error creating server listener: Operation not permitted (os error 1)
thread 'test::test_download_example_with_cache' panicked at /private/tmp/nix-build-cargo-lambda-1.6.3.drv-1/cargo-lambda-1.6.3-vendor/httpmock-0.7.0/src/api/server.rs:301:37:
Cannot get server address: RecvError(())


failures:
    test::test_download_example
    test::test_download_example_with_cache

test result: FAILED. 1 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p cargo-lambda-invoke --lib`
note: keeping build directory '/private/tmp/nix-build-cargo-lambda-1.6.3.drv-1'
error: builder for '/nix/store/vrk236rzibq2lcs2apjil5g7vyc5a53f-cargo-lambda-1.6.3.drv' failed with exit code 101;
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- cyber
- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

  :x: 1 package failed to build:

- cargo-lambda

  :white_check_mark: 26 packages built:

- arocc
- aroccPackages.latest-unwrapped
- aroccStdenv
- cargo-zigbuild
- clipbuzz
- colorstorm
- dt
- emacsPackages.zig-mode
- findup
- flow-editor
- glsl_analyzer
- linuxwave
- minizign
- ncdu
- superhtml
- zf
- zig
- zig.doc
- zigStdenv
- zig_0_11
- zig_0_11.doc
- zig_0_12
- zig_0_12.doc
- zls
- zon2nix
- ztags

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
