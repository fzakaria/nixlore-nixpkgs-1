From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_gst=5Fall=5F1:_1.24.10_=E2=86=92_1.26.0?=
Date: Sun, 16 Mar 2025 16:48:11 +0000
Message-ID: <390268.c2727537968@nixpkgs.nixlore.dev>
In-Reply-To: <390268@nixpkgs.nixlore.dev>
References: <390268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390268#issuecomment-2727537968
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing tests in `gst-plugins-rs`:
```
[1m[32m     Running[0m tests/uriplaylistbin.rs (build/target/x86_64-unknown-linux-gnu/debug/deps/uriplaylistbin-68e02419f63d4dcd)

running 12 tests
test decrease_iterations ... ignored
Fontconfig error: Cannot load default config file: No such file: (null)

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
test cache ... FAILED
test nb_streams_increasing ... ignored
test missing_file ... ok
test missing_http ... ok
test single_audio ... ok
test single_video ... ok
test multi_audio_video ... ok
test multi_audio ... ok
test infinite_to_finite ... ok
test iterations ... ok
test increase_iterations ... ok

failures:

---- cache stdout ----

thread 'cache' panicked at utils/uriplaylistbin/tests/uriplaylistbin.rs:270:9:
assertion `left == right` failed
  left: 0
 right: 2
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    cache

test result: FAILED. 9 passed; 1 failed; 2 ignored; 0 measured; 0 filtered out; finished in 4.70s

[1m[32m     Running[0m tests/reqwesthttpsrc.rs (build/target/x86_64-unknown-linux-gnu/debug/deps/reqwesthttpsrc-6812e3bc0acc8d2c)

running 16 tests
Fontconfig error: Cannot load default config file: No such file: (null)

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

thread '<unnamed>' panicked at net/reqwest/tests/reqwesthttpsrc.rs:447:44:
called `Result::unwrap()` on an `Err` value: StateChangeError

thread '<unnamed>' panicked at net/reqwest/tests/reqwesthttpsrc.rs:787:44:
called `Result::unwrap()` on an `Err` value: StateChangeError

thread '<unnamed>' panicked at net/reqwest/tests/reqwesthttpsrc.rs:1150:44:
called `Result::unwrap()` on an `Err` value: StateChangeError

thread '<unnamed>' panicked at net/reqwest/tests/reqwesthttpsrc.rs:390:44:
called `Result::unwrap()` on an `Err` value: StateChangeError

thread '<unnamed>' panicked at net/reqwest/tests/reqwesthttpsrc.rs:715:44:
called `Result::unwrap()` on an `Err` value: StateChangeError
fatal runtime error: failed to initiate panic, error 5
[1m[31merror[0m[1m:[0m test failed, to rerun pass `-p gst-plugin-reqwest --test reqwesthttpsrc`

Caused by:
  process didn't exit successfully: `/build/source/build/target/x86_64-unknown-linux-gnu/debug/deps/reqwesthttpsrc-6812e3bc0acc8d2c` (signal: 6, SIGABRT: process abort signal)



Error: CliError { error: Some(2 targets failed:
    `-p gst-plugin-reqwest --test reqwesthttpsrc`
    `-p gst-plugin-uriplaylistbin --test uriplaylistbin`), exit_code: 101 }

1/1 tests [1;31mFAIL          [0m 1935.01s   exit status 1


Summary of Failures:

1/1 tests [1;31mFAIL          [0m 1935.01s   exit status 1

Ok:                 0   
Expected Fail:      0   
Fail:               1   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0   
```
