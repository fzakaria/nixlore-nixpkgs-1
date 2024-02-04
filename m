From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zydis: 4.0.0 -> 4.1.0
Date: Sun, 04 Feb 2024 21:40:13 +0000
Message-ID: <286371.rc1477452803@nixpkgs.nixlore.dev>
In-Reply-To: <286371.patch.4b68221fbaeb@nixpkgs.nixlore.dev>
References: <286371@nixpkgs.nixlore.dev> <286371.patch.4b68221fbaeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286371#discussion_r1477452803
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zydis/default.nix b/pkgs/development/libraries/zydis/default.nix
> @@ -13,33 +13,25 @@ let
> [...]
> -  checkPhase = ''
> -    pushd ../tests
> -    python3 ./regression.py test ../build/ZydisInfo
> -    python3 ./regression_encoder.py \
> -      ../build/Zydis{Fuzz{ReEncoding,Encoder},TestEncoderAbsolute}
> -    popd
> -  '';
> -

The custom test invocation here is no longer necessary: Zydis' tests are [now integrated into CMake](https://github.com/zyantific/zydis/commit/a56a39f15efe64a41013ec142c028e6f72476232) and Nix invokes them automatically:

```
zydis> /nix/store/jacf2kn4dfj99c3ywbvfyg6w53xvxsfl-cmake-3.27.8/bin/ctest --force-new-ctest-process
zydis> Test project /build/source/build
zydis>     Start 1: ZydisRegression
zydis>     Start 2: ZydisRegressionEncoder
zydis> 1/2 Test #2: ZydisRegressionEncoder ...........   Passed    0.10 sec
zydis> 2/2 Test #1: ZydisRegression ..................   Passed    0.13 sec
zydis> 100% tests passed, 0 tests failed out of 2
zydis> Total Test time (real) =   0.13 sec
```
