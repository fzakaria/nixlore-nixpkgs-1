From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.48.0 -> 0.49.0 with fixing the checkPhase
Date: Thu, 20 Feb 2025 06:04:27 +0000
Message-ID: <382541.c2670547003@nixpkgs.nixlore.dev>
In-Reply-To: <382541@nixpkgs.nixlore.dev>
References: <382541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382541#issuecomment-2670547003
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test is failing for me regardless on aarch64 darwin:

```
error: builder for '/nix/store/d6kgfafj65y5lxnqwlvwqg58cr3pm9v3-dprint-0.49.0.drv' failed with exit code 101;
       last 25 log lines:
       > test plugins::implementations::test::should_support_shutdown_during_indefinite_host_formatting ... ok(B
       > test commands::editor::test::should_format_for_editor_service ... ok(B
       > test utils::unsync::test::semaphore ... ok(B
       > test commands::config::test::config_update_should_upgrade_to_latest_plugins ... ok(B
       > test commands::config::test::config_update_should_always_upgrade_to_latest_plugins ... ok(B
       > test plugins::implementations::test::should_support_host_format_cancellation ... ok(B
       > test plugins::implementations::process::communicator::test::should_handle_killing_process_plugin ... ok(B
       > test plugins::implementations::process::communicator::test::should_handle_cancellation ... ok(B
       > test commands::lsp::test::should_format_with_lsp ... ok(B
       > test utils::url::test::unsafe_ignore_cert ... FAILED(B
       >
       > failures:
       >
       > ---- utils::url::test::unsafe_ignore_cert stdout ----
       > thread 'utils::url::test::unsafe_ignore_cert' panicked at crates/dprint/src/utils/url.rs:433:88:
       > called `Result::unwrap()` on an `Err` value: Error downloading https://localhost:8063/ - Error: https://localhost:8063/: Connection Failed: Connect error: Connection refused (os error 61)
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     utils::url::test::unsafe_ignore_cert
       >
       > test result: FAILED(B. 311 passed; 1 failed; 0 ignored; 0 measured; 4 filtered out; finished in 1.29s
       >
       > error: test failed, to rerun pass `-p dprint --bin dprint`
```
