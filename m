From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.0 -> 1.5.1-unstable-2024-04-01
Date: Sun, 07 Apr 2024 21:35:34 +0000
Message-ID: <298527.c2041616659@nixpkgs.nixlore.dev>
In-Reply-To: <298527@nixpkgs.nixlore.dev>
References: <298527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298527#issuecomment-2041616659
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good!

There is still a test failure under `aarch64-darwin`, it feels specific to nix's build environment so it could be skipped.
Test log
```
     Running tests/cli.rs (target/aarch64-apple-darwin/release/deps/cli-49276a274f19a142)

running 4 tests
test tests::first_run_prompt_accept ... FAILED
test tests::output_on_exit_without_cd ... ok
test tests::first_run_prompt_cancel ... ok
test tests::basic_run ... ok

failures:

---- tests::first_run_prompt_accept stdout ----
thread 'tests::first_run_prompt_accept' panicked at tests/cli.rs:132:5:
assertion `left == right` failed
  left: "Error: Io(Os { code: 30, kind: ReadOnlyFilesystem, message: \"Read-only file system\" })\r\n"
 right: "/private/tmp/nix-build-tere-1.5.1-unstable-2024-04-01.drv-0/.tmpOtGxew\r\n"
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    tests::first_run_prompt_accept

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.34s

error: test failed, to rerun pass `--test cli`
```
