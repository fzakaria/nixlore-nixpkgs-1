From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: 2.30.52 -> 2.32.52
Date: Tue, 04 Mar 2025 15:32:37 +0000
Message-ID: <386759.c2698039772@nixpkgs.nixlore.dev>
In-Reply-To: <386759@nixpkgs.nixlore.dev>
References: <386759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386759#issuecomment-2698039772
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`testtimer` test is failing on `x86_64-darwin`

```rust

error: builder for '/nix/store/j6rlvy0w57g1szbd2qys27h5r759gnkm-sdl2-compat-2.32.52.drv' failed with exit code 1;
       last 25 log lines:
       >       Start 10: testthread
       >  7/13 Test  #9: testqsort ........................   Passed    0.03 sec
       >       Start 11: testtimer
       >  8/13 Test #11: testtimer ........................***Failed    0.74 sec
       > 2025-03-04 15:28:08.665 testtimer[39443:84722] Sanity-checking GetTicks
       > 2025-03-04 15:28:09.335 testtimer[39443:84722] ERROR: testtimer.c: Delta time erratic at iter 192. Delay 1ms = 101 ms in ticks, 101 ms in ticks64
       >
       >       Start 12: testver
       >  9/13 Test #12: testver ..........................   Passed    0.02 sec
       >       Start 13: testautomation
       > 10/13 Test  #2: testerror ........................   Passed    5.69 sec
       > 11/13 Test  #1: testatomic .......................   Passed    7.96 sec
       > 12/13 Test #10: testthread .......................   Passed   10.99 sec
       > 13/13 Test #13: testautomation ...................   Passed   12.91 sec
       >
       > 92% tests passed, 1 tests failed out of 13
       >
       > Total Test time (real) =  13.80 sec
       >
       > The following tests FAILED:
       >        11 - testtimer (Failed)
       > Errors while running CTest
       > FAILED: CMakeFiles/test.util
       > cd /tmp/nix-build-sdl2-compat-2.32.52.drv-0/source/build && /nix/store/09z9lbk25n46m7fb6snmsf2hipqw45pp-cmake-3.31.5/bin/ctest --force-new-ctest-process
       > ninja: build stopped: subcommand failed.
```
