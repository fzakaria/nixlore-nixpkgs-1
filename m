From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 24.06.2 -> 24.06.3, rust 1.80 fix
Date: Sat, 10 Aug 2024 12:18:30 +0000
Message-ID: <333602.c2281417263@nixpkgs.nixlore.dev>
In-Reply-To: <333602@nixpkgs.nixlore.dev>
References: <333602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333602#issuecomment-2281417263
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the anki-sync-server tests aren’t happy.

hmm...
```
failures:

---- scheduler::answering::test::state_application stdout ----
thread 'scheduler::answering::test::state_application' panicked at rslib/src/scheduler/answering/mod.rs:593:9:
assertion `left == right` failed
  left: Normal(Learning(LearnState { remaining_steps: 2, scheduled_secs: 60, elapsed_secs: 0, memory_state: None }))
 right: Normal(Learning(LearnState { remaining_steps: 2, scheduled_secs: 60, elapsed_secs: 1, memory_state: None }))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    scheduler::answering::test::state_application

test result: FAILED. 290 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.35s
```
For the tests while building the package... But it passes locally (I could build the package when submitting this); so the problem doesn't look like related to the `time` crate update but perhaps actual CPU perf (ofborg is too fast?!)

Looking at the test it's checking answering the same card twice yields the same result but it looks like on ofborg one test ran in under 1s and not the other...
If it was just the passthru tests I'd be tempted to ignore but I guess the package won't build without this, right?

I'll have a closer look tomorrow.
