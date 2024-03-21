From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Thu, 21 Mar 2024 08:06:21 +0000
Message-ID: <284010.c2011532583@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2011532583
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few tests fail:
```
    Finished release [optimized + debuginfo] target(s) in 6m 53s
     Running unittests src/zed.rs (target/x86_64-unknown-linux-gnu/release/deps/zed-b0377bd7235b5466)

running 4 tests
test tests::test_open_non_existing_file ... FAILED
test tests::test_open_add_new ... FAILED
test tests::test_open_file_in_many_spaces ... FAILED
test tests::test_bundled_languages ... ok

failures:

---- tests::test_open_non_existing_file stdout ----
thread 'tests::test_open_non_existing_file' panicked at crates/gpui/src/text_system.rs:136:9:
failed to resolve font 'Courier' or any of the fallbacks: Zed Mono, Helvetica, Cantarell, Ubuntu, Noto Sans

---- tests::test_open_add_new stdout ----
thread 'tests::test_open_add_new' panicked at crates/gpui/src/text_system.rs:136:9:
failed to resolve font 'Courier' or any of the fallbacks: Zed Mono, Helvetica, Cantarell, Ubuntu, Noto Sans
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- tests::test_open_file_in_many_spaces stdout ----
thread 'tests::test_open_file_in_many_spaces' panicked at crates/gpui/src/text_system.rs:136:9:
failed to resolve font 'Courier' or any of the fallbacks: Zed Mono, Helvetica, Cantarell, Ubuntu, Noto Sans


failures:
    tests::test_open_add_new
    tests::test_open_file_in_many_spaces
    tests::test_open_non_existing_file

test result: FAILED. 1 passed; 3 failed; 0 ignored; 0 measured; 15 filtered out; finished in 2.86s

error: test failed, to rerun pass `--lib`
```
