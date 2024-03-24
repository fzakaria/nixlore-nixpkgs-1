From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tere
Date: Sun, 24 Mar 2024 02:53:25 +0000
Message-ID: <298489.c2016673591@nixpkgs.nixlore.dev>
In-Reply-To: <298489@nixpkgs.nixlore.dev>
References: <298489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298489#issuecomment-2016673591
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug was apparently [fixed here](https://github.com/mgunyho/tere/commit/8cadf56d5a835da844c70c54f026a22f6c640c8f), but upgrading to the latest release (or git commit) just gives new errors, which have been [mentioned but not fixed here](https://github.com/mgunyho/tere/issues/93).

I assume that these errors starting, especially in the Nix build system, show that it's some kind of issue with upgrades to dependencies.

```
running 4 tests
test output_on_exit_without_cd ... FAILED
test first_run_prompt_accept ... FAILED
test first_run_prompt_cancel ... FAILED
test basic_run ... FAILED

failures:

---- output_on_exit_without_cd stdout ----
thread 'output_on_exit_without_cd' panicked at tests/cli.rs:76:5:
assertion `left == right` failed
  left: "Error: Io(Os { code: 2, kind: NotFound, message: \"No such file or directory\" })\r\n"
 right: "tere: Exited without changing folder\r\n"
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- first_run_prompt_accept stdout ----
thread 'first_run_prompt_accept' panicked at tests/cli.rs:126:5:
assertion failed: ptn.find(&output).is_some()

---- first_run_prompt_cancel stdout ----
thread 'first_run_prompt_cancel' panicked at tests/cli.rs:96:5:
assertion failed: ptn.find(&output).is_some()

---- basic_run stdout ----
thread 'basic_run' panicked at tests/cli.rs:61:5:
assertion `left == right` failed
  left: "Error: Io(Os { code: 2, kind: NotFound, message: \"No such file or directory\" })\r\n"
 right: "/build/.tmpbctZr0\r\n"


failures:
    basic_run
    first_run_prompt_accept
    first_run_prompt_cancel
    output_on_exit_without_cd

test result: FAILED. 0 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.11s
```
