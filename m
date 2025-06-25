From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 25 Jun 2025 19:26:33 +0000
Message-ID: <390150.c3005900322@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-3005900322
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure what to do here. The ofborg failures look a bit like they could be caused by a really overloaded build box.
```
The following tests FAILED:
          1 - Foundation (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8
error: builder for '/nix/store/7zv191z4wl1agydsiq9c4pv76dgbs3xr-poco-1.14.1.drv' failed with exit code 2;
       last 25 log lines:
       >
       > !!!FAILURES!!!
       > Runs: 842   Failures: 3   Errors: 0
       >
       > There were 3 failures:
       >  1: CppUnit::TestCaller<TimestampTest>.testTimestamp
       >     "d >= 180000 && d <= 300000"
       >     in "/tmp/nix-build-poco-1.14.1.drv-0/source/Foundation/testsuite/src/TimestampTest.cpp", line 49
       >  2: CppUnit::TestCaller<ExpireLRUCacheTest>.testExpireN
       >     "aCache.has(1)"
       >     in "/tmp/nix-build-poco-1.14.1.drv-0/source/Foundation/testsuite/src/ExpireLRUCacheTest.cpp", line 92
       >  3: CppUnit::TestCaller<UniqueExpireLRUCacheTest>.testExpireN
       >     "aCache.has(1)"
       >     in "/tmp/nix-build-poco-1.14.1.drv-0/source/Foundation/testsuite/src/UniqueExpireLRUCacheTest.cpp", line 126
       >
       >
       >
       > 92% tests passed, 1 tests failed out of 12
       >
       > Total Test time (real) = 328.71 sec
       >
       > The following tests FAILED:
       >       1 - Foundation (Failed)
       > Errors while running CTest
       > make: *** [Makefile:91: test] Error 8
       For full logs, run 'nix log /nix/store/7zv191z4wl1agydsiq9c4pv76dgbs3xr-poco-1.14.1.drv'.
```
That they are possibly this flaky is... bad, but probably not something that we can fix. Some possible future directions
1. Open a Bug report upstream and hope they fix this eventually
1. Add a separate diff that disables these tests in nixpkgs, because our builder is (probably) too ~slow~ overloaded to handle them
1. Just add them to the diff that disables tests broken in nixpkgs
1. Investigate Deeper to find out why these tests break

I am leaning towards option 2, but would like some guidance here, as I'm still a fairly new nixpkgs contributor.
