From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Mon, 31 Mar 2025 18:24:51 +0000
Message-ID: <384838.c2767056058@nixpkgs.nixlore.dev>
In-Reply-To: <384838@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#issuecomment-2767056058
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I rebased my changes and excluded that flakey test. Please take one final look @06kellyjac @SuperSandro2000, I believe this is now ready for merge. I tested my latest changes by building aarch64-darwin.

One more change I had to make: I undid my sqlite unvendor change because the latest Deno version requires sqlite 3.49 and nixpkgs is at 3.48. A test case actually failed when I tried the nixpkgs sqlite version:

```
       > [sqlite_test 001.60] running 18 tests from ./tests/unit_node/sqlite_test.ts
       > [sqlite_test 001.60] [node/sqlite] in-memory databases ...
       >
       > thread 'node_unit_tests::sqlite_test' panicked at tests/integration/node_unit_tests.rs:194:3:
       > assertion `left == right` failed: Deno should have exited cleanly
       >   left: Some(0)
       >  right: Some(1)
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     node_unit_tests::sqlite_test
       >
       > test result: FAILED. 763 passed; 1 failed; 10 ignored; 0 measured; 42 filtered out; finished in 95.82s
```

[This](https://github.com/denoland/deno/commit/fb3df15fc827f51ffbc3460338cc240e46976175) seems to be the related change.
