From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sommelier
Date: Fri, 03 Jan 2025 21:56:44 +0000
Message-ID: <332332.c2569868208@nixpkgs.nixlore.dev>
In-Reply-To: <332332@nixpkgs.nixlore.dev>
References: <332332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332332#issuecomment-2569868208
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that these three commits break the tests:

https://gitlab.freedesktop.org/wayland/wayland/-/commit/2a91f01d6c617f8f2bd1c5bf18cfa9bd21a732f6

causes:
```
terminate called after throwing an instance of 'testing::internal::GoogleTestFailureException'
  what():  ../sommelier-transform-test.cc:499: Failure
Expected equality of these values:
  x
    Which is: 4054
  wl_fixed_from_double(0.9 * 16 * 1.1)
    Which is: 4055
```

https://gitlab.freedesktop.org/wayland/wayland/-/commit/d275bc7f84f1cffb62cfb31f55f00dc2c5968cc9
https://gitlab.freedesktop.org/wayland/wayland/-/commit/47de87263c88d3e23c7d7eb6d56ff75ddc8a02ef

cause:
```
Running phase: checkPhase
mesonCheckPhase flags: --timeout-multiplier=0
1/1 sommelier_test        FAIL            0.07s   killed by signal 11 SIGSEGV
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=192 MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/sommelier_test
✀
[==========] Running 110 tests from 10 test suites.
[----------] Global test environment set-up.
[----------] 6 tests from LinuxDmabufTest
[ RUN      ] LinuxDmabufTest.BindVersion1_SendsOnlyFormats
```

Reverting them fixes the build. However we can just disable testing `doCheck = false;` and hope for the best.
