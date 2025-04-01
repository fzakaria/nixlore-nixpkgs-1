From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.8.2 -> 0.8.2-unstable-2025-04-14
Date: Tue, 01 Apr 2025 15:36:26 +0000
Message-ID: <394720.c2769785144@nixpkgs.nixlore.dev>
In-Reply-To: <394720@nixpkgs.nixlore.dev>
References: <394720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394720#issuecomment-2769785144
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 2 failing tests here.
```
quickwit> ---- rendezvous_hasher::tests::test_utils_sort_by_rendez_vous_hash stdout ----
quickwit>
quickwit> thread 'rendezvous_hasher::tests::test_utils_sort_by_rendez_vous_hash' panicked at quickwit-common/src/rendezvous_hasher.rs:67:9:
quickwit> assertion `left == right` failed
quickwit>   left: [127.0.0.1:10000, 127.0.0.3:10000, 127.0.0.2:10000, 127.0.0.4:10000]
quickwit>  right: [127.0.0.1:10000, 127.0.0.2:10000, 127.0.0.3:10000, 127.0.0.4:10000]
quickwit> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
quickwit>
quickwit> ---- rate_limiter::tests::test_rate_limiter_acquire stdout ----
quickwit>
quickwit> thread 'rate_limiter::tests::test_rate_limiter_acquire' panicked at quickwit-common/src/rate_limiter.rs:173:9:
quickwit> assertion failed: !rate_limiter.acquire_bytes(ByteSize::kb(20))
quickwit>
quickwit>
quickwit> failures:
quickwit>     rate_limiter::tests::test_rate_limiter_acquire
quickwit>     rendezvous_hasher::tests::test_utils_sort_by_rendez_vous_hash
quickwit>
quickwit> test result: FAILED. 81 passed; 2 failed; 0 ignored; 0 measured; 2 filtered out; finished in 0.51s
```

Can you have a look at these and determine if these tests have been disabled / fixed / are patchable etc.?

The first failure [is reproduced on hydra](https://cache.nixos.org/log/6d3hv8ikc37v81zzwdghf3d01giwh5zk-quickwit-0.8.2.drv), but the second one seems new.
