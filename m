From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Mon, 02 Jun 2025 16:21:30 +0000
Message-ID: <384838.c2931465410@nixpkgs.nixlore.dev>
In-Reply-To: <384838@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#issuecomment-2931465410
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can build both linux fine, but darwin fails with this:

```
test repl::pty_complete_imports_no_panic_empty_specifier ... FAILED

failures:

---- repl::pty_complete_imports_no_panic_empty_specifier stdout ----
command /private/tmp/nix-build-deno-2.3.5.drv-0/source/target/aarch64-apple-darwin/release/deno repl -A
command cwd /private/tmp/nix-build-deno-2.3.5.drv-0/deno-cli-test8Iz5Gq
------ Start Full Text ------
"Deno 2.3.5\r\nexit using ctrl+d, ctrl+c, or close()\r\n\u{1b}[?2004h\r\u{1b}[K> \r\u{1b}[2C\r\u{1b}[K> i\r\u{1b}[3C\r\u{1b}[K> im\r\u{1b}[4C\r\u{1b}[K> imp\r\>
------- End Full Text -------
Next text: "Deno 2.3.5\r\nexit using ctrl+d, ctrl+c, or close()\r\n\r> \r\r> i\r\r> im\r\r> imp\r\r> impo\r\r> impor\r\r> import\r\r> import \r\r> import '\r"

thread 'repl::pty_complete_imports_no_panic_empty_specifier' panicked at tests/integration/repl_tests.rs:189:15:
Timed out.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    repl::pty_complete_imports_no_panic_empty_specifier

test result: FAILED. 780 passed; 1 failed; 10 ignored; 0 measured; 45 filtered out; finished in 183.84s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`
```

(repeatedly)

Edit: That's with sandbox, though, on the community-builder. Is this expected?
