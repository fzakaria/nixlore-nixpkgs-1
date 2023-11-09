From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `setBuildTargets` work in more cases
Date: Thu, 09 Nov 2023 00:17:17 +0000
Message-ID: <265925.rc1387335266@nixpkgs.nixlore.dev>
In-Reply-To: <265925.patch.f4bddddb771c@nixpkgs.nixlore.dev>
References: <265925@nixpkgs.nixlore.dev> <265925.patch.f4bddddb771c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265925#discussion_r1387335266
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/setBuildTarget/haskell-setBuildTarget.cabal b/pkgs/test/haskell/setBuildTarget/haskell-setBuildTarget.cabal
> @@ -14,3 +14,8 @@ executable bar
>    main-is:             Bar.hs
>    build-depends:       base
>    default-language:    Haskell2010
> +
> +test-suite tests
> +  main-is:             Test.hs
> +  build-depends:       base
> +  default-language:    Haskell2010

How about including some sort of breakage in this test, so that if it were to be compiled, it would fail?

That way we would be able to test that the test suite is actually disabled, as expected.  And GHC never even tries to compile it.
