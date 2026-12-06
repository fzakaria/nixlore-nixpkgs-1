From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] telegram-desktop: 7.4.4 -> 7.5.3
Date: Sun, 06 Dec 2026 21:18:46 +0000
Message-ID: <595331.c7465129847@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7465129847
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206211846.M9Wj8ygWwSBeGwNIteY3BHCcB14C9OXooQOaRf6zD-8@z>

tmath test failure on aarch64-darwin.
```
2026-12-06T21:16:06.5957410Z error: Cannot build '/nix/store/panq4aibjcmz7rhq4b8p93wrr4nm6136-tmath-0-unstable-2026-12-03.drv'.
2026-12-06T21:16:06.5963440Z        Reason: builder failed with exit code 101.
2026-12-06T21:16:06.5964020Z        Output paths:
2026-12-06T21:16:06.5964570Z          /nix/store/dx65qr0dlic0sppqh1s3ry1b0ndw1pv3-tmath-0-unstable-2026-12-03
2026-12-06T21:16:06.5965230Z        Last 25 log lines:
2026-12-06T21:16:06.5965550Z        >
2026-12-06T21:16:06.5966510Z        > ---- tests::deepest_formulas_fit_half_the_stack stdout ----
2026-12-06T21:16:06.5967010Z        > 776 match, 1 differ
2026-12-06T21:16:06.5967310Z        >
2026-12-06T21:16:06.5968400Z        > thread '<unnamed>' (54501) panicked at compare/src/main.rs:455:9:
2026-12-06T21:16:06.5969440Z        > differ: ["c3/94/size-0"]
2026-12-06T21:16:06.5970000Z        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
2026-12-06T21:16:06.5970410Z        >
2026-12-06T21:16:06.5970900Z        > thread 'tests::deepest_formulas_fit_half_the_stack' (54499) panicked at compare/src/main.rs:505:14:
2026-12-06T21:16:06.5971320Z        > no panic: Any { .. }
2026-12-06T21:16:06.5971630Z        >
2026-12-06T21:16:06.5971960Z        > ---- tests::regressions_match_the_golden stdout ----
2026-12-06T21:16:06.5972920Z        > 776 match, 1 differ
2026-12-06T21:16:06.5973250Z        >
2026-12-06T21:16:06.5973580Z        > thread 'tests::regressions_match_the_golden' (54510) panicked at compare/src/main.rs:455:9:
2026-12-06T21:16:06.5974150Z        > differ: ["c3/94/size-0"]
2026-12-06T21:16:06.5974400Z        >
2026-12-06T21:16:06.5974640Z        >
2026-12-06T21:16:06.5974830Z        > failures:
2026-12-06T21:16:06.5975120Z        >     tests::deepest_formulas_fit_half_the_stack
2026-12-06T21:16:06.5975590Z        >     tests::regressions_match_the_golden
2026-12-06T21:16:06.5975850Z        >
2026-12-06T21:16:06.5976260Z        > test result: FAILED. 3 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 4.29s
2026-12-06T21:16:06.5976650Z        >
2026-12-06T21:16:06.5976990Z        > error: test failed, to rerun pass `-p tmath-compare --bin tmath_compare
```
