From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmpc: 0.7.0 -> 0.8.0
Date: Mon, 17 Feb 2025 11:07:30 +0000
Message-ID: <382709.c2662780380@nixpkgs.nixlore.dev>
In-Reply-To: <382709@nixpkgs.nixlore.dev>
References: <382709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382709#issuecomment-2662780380
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure on Darwin:

```rust

failures:
---- core::scheduler::tests::interleaves_repeated_and_scheduled_jobs stdout ----
thread 'core::scheduler::tests::interleaves_repeated_and_scheduled_jobs' panicked at src/core/scheduler/mod.rs:372:9:
assertion `left == right` failed
  left: [5, 6, 1, 2, 7, 8, 9, 1, 2]
 right: [5, 6, 1, 2, 7, 8, 1, 2, 9]
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
failures:
    core::scheduler::tests::interleaves_repeated_and_scheduled_jobs
test result: FAILED(B. 428 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.51s
```

cc @docbobo
