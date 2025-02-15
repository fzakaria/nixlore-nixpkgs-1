From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Sat, 15 Feb 2025 12:00:07 +0000
Message-ID: <381219.c2660889240@nixpkgs.nixlore.dev>
In-Reply-To: <381219@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#issuecomment-2660889240
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now compiles, but the full derivation fails to build due to a test failure:

```
error: builder for '/nix/store/j71q2p83dzd9nhdrg80yf41rhrh3z5yn-flac-1.5.0.drv' failed with exit code 2;
       last 25 log lines:
       > OK
       > test case66: whether -o does not change input file...  \c
       > OK
       > test case67: --append --block-number=0...  \c
       > OK
       > test case67: -o --append --block-number=0...  \c
       > diff: metaflac-test-files/out.meta: No such file or directory
       > ERROR: metadata does not match expected /build/source/test/metaflac-test-files/case67-expect.meta
       >
       >  5/10 Test  #8: seeking ..........................   Passed    0.56 sec
       >  6/10 Test  #1: libFLAC ..........................   Passed    2.04 sec
       >       Start  2: libFLAC++
       >  7/10 Test #10: compression ......................   Passed    1.52 sec
       >  8/10 Test  #2: libFLAC++ ........................   Passed    0.82 sec
       >  9/10 Test  #5: flac .............................   Passed    8.45 sec
       > 10/10 Test  #9: streams ..........................   Passed  141.53 sec
       >
       > 90% tests passed, 1 tests failed out of 10
       >
       > Total Test time (real) = 142.41 sec
       >
       > The following tests FAILED:
       >          6 - metaflac (Failed)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run 'nix-store -l /nix/store/j71q2p83dzd9nhdrg80yf41rhrh3z5yn-flac-1.5.0.drv'.
```

It’s weird, `git log 1.4.3..1.5.0 --stat -- test/metaflac-test-files` shows no changes to the test files in 1.5.0, this `case67-expect.meta` was already there in 1.4.3 … but the tests were enabled previously, right? :thinking:
