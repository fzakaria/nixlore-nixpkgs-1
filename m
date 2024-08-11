From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 24.06.2 -> 24.06.3, rust 1.80 fix
Date: Sun, 11 Aug 2024 01:59:14 +0000
Message-ID: <333602.c2282350043@nixpkgs.nixlore.dev>
In-Reply-To: <333602@nixpkgs.nixlore.dev>
References: <333602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333602#issuecomment-2282350043
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, and that's another test...

So, I managed to reproduce the first one:
```
# get exact test command to save time
$ cargo test state_application -vv
[..]
     Running `BUILDHASH='' CARGO=/home/me/.rustup/toolchains/1.75-x86_64-unknown-linux-gnu/bin/cargo CARGO_MANIFEST_DIR=/home/shared/anki/rslib CARGO_PKG_AUTHORS='Ankitects Pty Ltd and contributors <https://help.ankiweb.net>' CARGO_PKG_DESCRIPTION='Anki'\''s Rust library code' CARGO_PKG_HOMEPAGE='' CARGO_PKG_LICENSE=AGPL-3.0-or-later CARGO_PKG_LICENSE_FILE='' CARGO_PKG_NAME=anki CARGO_PKG_README=README.md CARGO_PKG_REPOSITORY='' CARGO_PKG_RUST_VERSION=1.65 CARGO_PKG_VERSION=0.0.0 CARGO_PKG_VERSION_MAJOR=0 CARGO_PKG_VERSION_MINOR=0 CARGO_PKG_VERSION_PATCH=0 CARGO_PKG_VERSION_PRE='' DESCRIPTORS_BIN=/home/shared/anki/out/rslib/proto/descriptors.bin LD_LIBRARY_PATH='/home/shared/anki/target/debug/build/blake3-e1c2eaa3ea1353d6/out:/home/shared/anki/target/debug/build/libsqlite3-sys-d858c897463bfc3e/out:/home/shared/anki/target/debug/build/ring-121d92ec416d412f/out:/home/shared/anki/target/debug/build/ring-becd1effa347c194/out:/home/shared/anki/target/debug/build/zstd-sys-a552024e16331816/out:/home/shared/anki/target/debug/deps:/home/shared/anki/target/debug:/home/me/.rustup/toolchains/1.75-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/lib:/home/me/.rustup/toolchains/1.75-x86_64-unknown-linux-gnu/lib:/opt/wayland/lib64' MACOSX_DEPLOYMENT_TARGET=10.13.4 OUT_DIR=/home/shared/anki/target/debug/build/anki-ecad133eca790a53/out PROTOC=/home/shared/anki/out/extracted/protoc/bin/protoc PYO3_NO_PYTHON=1 STRINGS_PY=/home/shared/anki/out/pylib/anki/_fluent.py STRINGS_TS=/home/shared/anki/out/ts/lib/generated/ftl.ts /home/shared/anki/target/debug/deps/anki-8332ed472bc6ea15 state_appli`

running 1 test
test scheduler::answering::test::state_application ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 290 filtered out; finished in 0.03s
[...]
$ date; while a=$(BUILDHASH='' CARGO=/home/me/.rustup/toolchains/1.75-x86_64-unknown-linux-gnu/bin/cargo CARGO_MANIFEST_DIR=/home/shared/anki/rslib CARGO_PKG_AUTHORS='Ankitects Pty Ltd and contributors <https://help.ankiweb.net>' CARGO_PKG_DESCRIPTION='Anki'\''s Rust library code' CARGO_PKG_HOMEPAGE='' CARGO_PKG_LICENSE=AGPL-3.0-or-later CARGO_PKG_LICENSE_FILE='' CARGO_PKG_NAME=anki CARGO_PKG_README=README.md CARGO_PKG_REPOSITORY='' CARGO_PKG_RUST_VERSION=1.65 CARGO_PKG_VERSION=0.0.0 CARGO_PKG_VERSION_MAJOR=0 CARGO_PKG_VERSION_MINOR=0 CARGO_PKG_VERSION_PATCH=0 CARGO_PKG_VERSION_PRE='' DESCRIPTORS_BIN=/home/shared/anki/out/rslib/proto/descriptors.bin LD_LIBRARY_PATH='/home/shared/anki/target/debug/build/blake3-e1c2eaa3ea1353d6/out:/home/shared/anki/target/debug/build/libsqlite3-sys-d858c897463bfc3e/out:/home/shared/anki/target/debug/build/ring-121d92ec416d412f/out:/home/shared/anki/target/debug/build/ring-becd1effa347c194/out:/home/shared/anki/target/debug/build/zstd-sys-a552024e16331816/out:/home/shared/anki/target/debug/deps:/home/shared/anki/target/debug:/home/me/.rustup/toolchains/1.75-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/lib:/home/me/.rustup/toolchains/1.75-x86_64-unknown-linux-gnu/lib:/opt/wayland/lib64' MACOSX_DEPLOYMENT_TARGET=10.13.4 OUT_DIR=/home/shared/anki/target/debug/build/anki-ecad133eca790a53/out PROTOC=/home/shared/anki/out/extracted/protoc/bin/protoc PYO3_NO_PYTHON=1 STRINGS_PY=/home/shared/anki/out/pylib/anki/_fluent.py STRINGS_TS=/home/shared/anki/out/ts/lib/generated/ftl.ts /home/shared/anki/target/debug/deps/anki-8332ed472bc6ea15 unicode_norm state_appli); do :; done; date; echo "$a"
Sun 11 Aug 10:37:29 JST 2024
Sun 11 Aug 10:37:43 JST 2024

running 2 tests
test media::check::test::unicode_normalization ... ok
test scheduler::answering::test::state_application ... FAILED

failures:

---- scheduler::answering::test::state_application stdout ----
thread 'scheduler::answering::test::state_application' panicked at rslib/src/scheduler/answering/mod.rs:672:9:
assertion `left == right` failed
  left: Normal(Relearning(RelearnState { learning: LearnState { remaining_steps: 1, scheduled_secs: 600, elapsed_secs: 0, memory_state: None }, review: ReviewState { scheduled_days: 1, elapsed_days: 1, ease_factor: 2.45, lapses: 1, leeched: false, memory_state: None } }))
 right: Normal(Relearning(RelearnState { learning: LearnState { remaining_steps: 1, scheduled_secs: 600, elapsed_secs: 1, memory_state: None }, review: ReviewState { scheduled_days: 1, elapsed_days: 1, ease_factor: 2.45, lapses: 1, leeched: false, memory_state: None } }))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    scheduler::answering::test::state_application

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 289 filtered out; finished in 0.03s
```
This fails in anywhere from 10s to a bit over 1min

I thought I couldn't get it to run without adding the unicode_normalization test but I apparently can, so it's not something we can fix by just slapping a `-j 1` :/

So for this one, we could just patch the test out (or fuzz the time), and I wouldn't loose sleep over it.

For the unicode normalization test however I couldn't reproduce it and I have honestly no idea at this point; I couldn't get a similar loop to reproduce it, even running all the media checks in case tests interfere with each other (they each get their own tempdir but you never know...)

Long term, I've opened https://github.com/ankitects/anki/issues/3353 to report both problems

Short term I don't know, since ofborg didn't hit it I assume the unicode error also _is_ a race, just one I can't hit on my weak laptop (or perhaps something with the rust version? I've left the project's rust-toolchain.toml forcing 1.75 here); but I don't even know how to properly skip specific tests in rust so I'll give it a few days for upstream to react first...
