From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogun: disable failing tests
Date: Mon, 02 Dec 2024 07:35:53 +0000
Message-ID: <360883.c2510780847@nixpkgs.nixlore.dev>
In-Reply-To: <360883@nixpkgs.nixlore.dev>
References: <360883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360883#issuecomment-2510780847
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI some tests fail for me on `aarch64-linux` (VM running on macOS):

```
┃        > 99% tests passed, 2 tests failed out of 359
┃        >
┃        > Total Test time (real) =   3.04 sec
┃        >
┃        > The following tests FAILED:
┃        >      124 - unit-SGVectorTest (Failed)
┃        >      250 - unit-QuadraticTimeMMD (Failed)
```

```
shogun-aarch64-linux> /build/source/tests/unit/statistical_testing/QuadraticTimeMMD_unittest.cc:279: Failure
shogun-aarch64-linux> The difference between var and 0.0042963027954101562 is 2.384185791015625e-07, which exceeds 1.19209289550781250000000000000000000e-7F, where
shogun-aarch64-linux> var evaluates to 0.0042965412139892578,
shogun-aarch64-linux> 0.0042963027954101562 evaluates to 0.0042963027954101562, and
shogun-aarch64-linux> 1.19209289550781250000000000000000000e-7F evaluates to 1.1920928955078125e-07.
```

```
shogun-aarch64-linux> /build/source/tests/unit/lib/SGVector_unittest.cc:164: Failure
shogun-aarch64-linux>       Expected: c[i]
shogun-aarch64-linux>       Which is: 1200.17
shogun-aarch64-linux> To be equal to: 1.5*a[i]+1.3*a[i]
shogun-aarch64-linux>       Which is: 1200.17
shogun-aarch64-linux> /build/source/tests/unit/lib/SGVector_unittest.cc:164: Failure
shogun-aarch64-linux>       Expected: c[i]
shogun-aarch64-linux>       Which is: -684.482
shogun-aarch64-linux> To be equal to: 1.5*a[i]+1.3*a[i]
shogun-aarch64-linux>       Which is: -684.482
shogun-aarch64-linux> /build/source/tests/unit/lib/SGVector_unittest.cc:164: Failure
shogun-aarch64-linux>       Expected: c[i]
shogun-aarch64-linux>       Which is: -489.258
shogun-aarch64-linux> To be equal to: 1.5*a[i]+1.3*a[i]
shogun-aarch64-linux>       Which is: -489.258
shogun-aarch64-linux> /build/source/tests/unit/lib/SGVector_unittest.cc:164: Failure
shogun-aarch64-linux>       Expected: c[i]
shogun-aarch64-linux>       Which is: -1922.72
shogun-aarch64-linux> To be equal to: 1.5*a[i]+1.3*a[i]
shogun-aarch64-linux>       Which is: -1922.72
shogun-aarch64-linux> [  FAILED  ] SGVectorTest.misc (0 ms)
```
