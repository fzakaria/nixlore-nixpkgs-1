From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 24.06.3 -> 24.11
Date: Fri, 06 Dec 2024 10:18:27 +0000
Message-ID: <361951.c2522747822@nixpkgs.nixlore.dev>
In-Reply-To: <361951@nixpkgs.nixlore.dev>
References: <361951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361951#issuecomment-2522747822
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passed on aarch64-linux but one of the rust tests failed on x86_64:
```
---- deckconfig::update::test::should_keep_at_least_one_remaining_relearning_step stdout ----
thread 'deckconfig::update::test::should_keep_at_least_one_remaining_relearning_step' panicked at rslib/src/scheduler/answering/mod.rs:557:61:
called `Result::unwrap()` on an `Err` value: InvalidInput { source: InvalidInputError { message: "bug: card modified without updating queue: id:1733439758805 card:1733439759 entry:1733439758", source: None, backtrace: None } }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
failures:
    deckconfig::update::test::should_keep_at_least_one_remaining_relearning_step
```

There have been other flaky tests that had been disabled in the past, would need to investigate these..
(iirc upstream fixed them so we could re-enable them)
