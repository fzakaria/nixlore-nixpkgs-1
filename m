From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 31 Oct 2023 16:57:09 +0000
Message-ID: <263048.rc1377904490@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372750072@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372750072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1377904490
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

I think I see what you mean now, and after inspecting it I wonder if these lines are the issue.
```console
==719== Source and destination overlap in memcpy_chk(0x1ffeffe352, 0x1ffeffe351, 7)
==719==    at 0x484D592: __memcpy_chk (in /nix/store/x8bsr30scw226s3w74frdrpvfg637pwl-valgrind-3.21.0/libexec/valgrind/vgpreload_memcheck-amd64-linux.so)
==719==    by 0x67A098: dtoa_normal_Test::TestBody() (in /build/source/build/bin/unittest)
==719==    by 0x48AFCAC: void testing::internal::HandleExceptionsInMethodIfSupported<testing::Test, void>(testing::Test*, void (testing::Test::*)(), char const*) (in /nix/store/jswc4nv9v8n64pcb5mljjf3g0cjv0fm6-g>
==719==    by 0x489E47D: testing::Test::Run() (in /nix/store/jswc4nv9v8n64pcb5mljjf3g0cjv0fm6-gtest-1.12.1/lib/libgtest.so.1.12.1)
==719==    by 0x489E634: testing::TestInfo::Run() (in /nix/store/jswc4nv9v8n64pcb5mljjf3g0cjv0fm6-gtest-1.12.1/lib/libgtest.so.1.12.1)
==719==    by 0x489E754: testing::TestSuite::Run() (in /nix/store/jswc4nv9v8n64pcb5mljjf3g0cjv0fm6-gtest-1.12.1/lib/libgtest.so.1.12.1)
==719==    by 0x48A558E: testing::internal::UnitTestImpl::RunAllTests() (in /nix/store/jswc4nv9v8n64pcb5mljjf3g0cjv0fm6-gtest-1.12.1/lib/libgtest.so.1.12.1)
==719==    by 0x489E91A: testing::UnitTest::Run() (in /nix/store/jswc4nv9v8n64pcb5mljjf3g0cjv0fm6-gtest-1.12.1/lib/libgtest.so.1.12.1)
==719==    by 0x5FAB2D: main (in /build/source/build/bin/unittest)
==719==
...
```
Never used valgrind before so I didn't think that was an error before.
[log.txt](https://github.com/NixOS/nixpkgs/files/13219310/log.txt)
