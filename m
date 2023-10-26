From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 15:38:55 +0000
Message-ID: <263048.rc1373376663@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372750072@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372750072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1373376663
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/unstable.nix b/pkgs/development/libraries/rapidjson/unstable.nix
> @@ -30,6 +30,9 @@ stdenv.mkDerivation rec {
>        url = "https://git.alpinelinux.org/aports/plain/community/rapidjson/do-not-include-gtest-src-dir.patch?id=9e5eefc7a5fcf5938a8dc8a3be8c75e9e6809909";
>        hash = "sha256-BjSZEwfCXA/9V+kxQ/2JPWbc26jQn35CfN8+8NW24s4=";
>      })
> +
> +    # Due to some update in nixpkgs, valgrind is broken here

This is the only thing it tells me.

```console
[----------] Global test environment tear-down
[==========] 464 tests from 33 test suites ran. (9980 ms total)
[  PASSED  ] 464 tests.
==719== 
==719== HEAP SUMMARY:
==719==     in use at exit: 0 bytes in 0 blocks
==719==   total heap usage: 60,407 allocs, 60,407 frees, 174,209,515 bytes allocated
==719== 
==719== All heap blocks were freed -- no leaks are possible
==719== 
==719== For lists of detected and suppressed errors, rerun with: -s
==719== ERROR SUMMARY: 989242 errors from 13 contexts (suppressed: 0 from 0)

3/3 Test #1: perftest .........................   Passed   29.85 sec

67% tests passed, 1 tests failed out of 3

Total Test time (real) =  29.85 sec

The following tests FAILED:
          3 - valgrind_unittest (Failed)
Errors while running CTest
```
