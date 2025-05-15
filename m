From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Thu, 15 May 2025 00:43:00 +0000
Message-ID: <387308.c2881906255@nixpkgs.nixlore.dev>
In-Reply-To: <387308@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#issuecomment-2881906255
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
failures:

---- glue_cli_tests::rust_list_recursive_union stdout ----
here

thread 'glue_cli_tests::rust_list_recursive_union' panicked at crates/cli_test_utils/src/command.rs:82:9:
Command failed

Command: /build/source/target/release/roc dev /build/source/crates/glue/tests/fixtures/rust/list-recursive-union/app.roc --build-host --suppress-build-host-warning

Exit Code: exit status: 1

Stdout:
rbt was: Rbt { default: Job::Job(R1 { command: Command::Command(R2 { args: [], tool: Tool::SystemTool(R3 { name: "test" }) }), input_files: ["foo"], job: [] }) }


Stderr:
🔨 Building host ...

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- glue_cli_tests::rust_single_tag_union stdout ----
here

thread 'glue_cli_tests::rust_single_tag_union' panicked at crates/cli_test_utils/src/command.rs:82:9:
Command failed

Command: /build/source/target/release/roc dev /build/source/crates/glue/tests/fixtures/rust/single-tag-union/app.roc --build-host --suppress-build-host-warning

Exit Code: exit status: 1

Stdout:
tag_union was: SingleTagUnion::OneTag


Stderr:
🔨 Building host ...



failures:
    glue_cli_tests::rust_list_recursive_union
    glue_cli_tests::rust_single_tag_union

test result: FAILED. 15 passed; 2 failed; 1 ignored; 0 measured; 0 filtered out; finished in 9.18s

error: test failed, to rerun pass `-p roc_glue --test test_glue_cli`
```
