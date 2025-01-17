From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.9.0 -> 4.11.0
Date: Fri, 17 Jan 2025 16:49:05 +0000
Message-ID: <374246.c2598773440@nixpkgs.nixlore.dev>
In-Reply-To: <374246@nixpkgs.nixlore.dev>
References: <374246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374246#issuecomment-2598773440
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to build `opencv` and almost `opencv.tests` on `x86_64-linux`. I only get this error after a few minutes of the test suite running:
> 
> ```
> /nix/store/gahml1l0j4dy1l5jh6v3hcp0lr9y6db3-xvfb-run-1+g87f6705/bin/.xvfb-run-wrapped: line 181: /nix/store/3wjiqxjwf3gsp78nm9k98m85mlfgyxn0-opencv-4.11.0-package_test
> s/opencv_test_gapi: No such file or directory
> ```

Not sure how important it is though.
`opencv.tests` is currently failing on `master` (for a different reason though):
```
[==========] 12058 tests from 267 test cases ran. (42693 ms total)
[  PASSED  ] 12052 tests.
[  FAILED  ] 6 tests, listed below:
[  FAILED  ] hal_intrin128.int32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.uint64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.int64x2_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float32x4_CPP_EMULATOR
[  FAILED  ] hal_intrin128.float64x2_CPP_EMULATOR

 6 FAILED TESTS
  YOU HAVE 14 DISABLED TESTS
```
