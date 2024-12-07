From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 24.06.3 -> 24.11
Date: Sat, 07 Dec 2024 07:01:54 +0000
Message-ID: <361951.c2524978177@nixpkgs.nixlore.dev>
In-Reply-To: <361951@nixpkgs.nixlore.dev>
References: <361951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361951#issuecomment-2524978177
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could get deckconfig::update::test::should_keep_at_least_one_remaining_relearning_step to fail on my laptop by just running it in a loop (after ~1-2k tries; about 2 mins)
```
$ cargo test -vv should_keep_at_least_one_remaining_relearning_step
...
grab the very long line that actually ran something
$ i=0; while BUILDHASH='' CARGO=/home/asmadeus/.rustup/toolchains/1.82.0-x86_64-unknown-linux-gnu/bin/cargo CARGO_MANIFEST_DIR=/home/shared/anki/rslib CARGO_PKG_AUTHORS='Ankitects Pty Ltd and contributors <https://help.ankiweb.net>' CARGO_PKG_DESCRIPTION='Anki'\''s Rust library code' CARGO_PKG_HOMEPAGE='' CARGO_PKG_LICENSE=AGPL-3.0-or-later CARGO_PKG_LICENSE_FILE='' CARGO_PKG_NAME=anki CARGO_PKG_README=README.md CARGO_PKG_REPOSITORY='' CARGO_PKG_RUST_VERSION=1.80 CARGO_PKG_VERSION=0.0.0 CARGO_PKG_VERSION_MAJOR=0 CARGO_PKG_VERSION_MINOR=0 CARGO_PKG_VERSION_PATCH=0 CARGO_PKG_VERSION_PRE='' DESCRIPTORS_BIN=/home/shared/anki/out/rslib/proto/descriptors.bin LD_LIBRARY_PATH='/home/shared/anki/target/debug/build/blake3-9cf1804407af6b48/out:/home/shared/anki/target/debug/build/libsqlite3-sys-521a7856f28c3ca9/out:/home/shared/anki/target/debug/build/ring-1f5a96420d9a73dd/out:/home/shared/anki/target/debug/build/ring-de37fd4f38f3f6b1/out:/home/shared/anki/target/debug/build/zstd-sys-ceda26dcbb83d3fc/out:/home/shared/anki/target/debug/deps:/home/shared/anki/target/debug:/home/asmadeus/.rustup/toolchains/1.82.0-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/lib:/home/asmadeus/.rustup/toolchains/1.82.0-x86_64-unknown-linux-gnu/lib:/opt/wayland/lib64' MACOSX_DEPLOYMENT_TARGET=10.13.4 OUT_DIR=/home/shared/anki/target/debug/build/anki-913348601b716ed8/out PROTOC=/home/shared/anki/out/extracted/protoc/bin/protoc PYO3_NO_PYTHON=1 STRINGS_PY=/home/shared/anki/out/pylib/anki/_fluent.py STRINGS_TS=/home/shared/anki/out/ts/lib/generated/ftl.ts /home/shared/anki/target/debug/deps/anki-cb2bb8435ea2d543 should_keep_at_least_one_remaining_relearning_step; do i=$((i+1)); done; echo $i
....

---- deckconfig::update::test::should_keep_at_least_one_remaining_relearning_step stdout ----
thread 'deckconfig::update::test::should_keep_at_least_one_remaining_relearning_step' panicked at rslib/src/scheduler/answering/mod.rs:557:61:
called `Result::unwrap()` on an `Err` value: InvalidInput { source: InvalidInputError { message: "bug: card modified without updating queue: id:1733554619996 card:1733554620 entry:1733554619", source: None, backtrace: None } }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    deckconfig::update::test::should_keep_at_least_one_remaining_relearning_step

1759
```
If you have time reporting it like I did in https://github.com/ankitects/anki/issues/3353 and just skipping it here is probably the way to go.
