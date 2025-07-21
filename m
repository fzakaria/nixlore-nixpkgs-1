From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.14.19 -> 0.15.2
Date: Mon, 21 Jul 2025 14:45:09 +0000
Message-ID: <424156.c3097084480@nixpkgs.nixlore.dev>
In-Reply-To: <424156@nixpkgs.nixlore.dev>
References: <424156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424156#issuecomment-3097084480
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after `aarch64-linux` runner deadlocking or running extremely low on memory (who knows), here's my frankenstein `nixpkgs-review` output (from [this GHA job](https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/16415057430)):

### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitbutler

Error logs: `aarch64-darwin`

gitbutler
<pre>
running 2 tests
test refspec::tests::parse_invalid_third_refspec ... ok(B
test executor::tokio::tests::test_askpass ... FAILED(B

failures:

---- executor::tokio::tests::test_askpass stdout ----

thread 'executor::tokio::tests::test_askpass' panicked at crates/gitbutler-git/src/executor/tokio/mod.rs:149:14:
create_askpass_server():: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    executor::tokio::tests::test_askpass

test result: FAILED(B. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p gitbutler-git --lib`</pre>

Error logs: `x86_64-darwin`

gitbutler
<pre>
running 2 tests
test refspec::tests::parse_invalid_third_refspec ... ok(B
test executor::tokio::tests::test_askpass ... FAILED(B

failures:

---- executor::tokio::tests::test_askpass stdout ----

thread 'executor::tokio::tests::test_askpass' panicked at crates/gitbutler-git/src/executor/tokio/mod.rs:149:14:
create_askpass_server():: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    executor::tokio::tests::test_askpass

test result: FAILED(B. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p gitbutler-git --lib`</pre>
