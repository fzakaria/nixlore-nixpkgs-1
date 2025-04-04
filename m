From: "thomie" <thomie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Fri, 04 Apr 2025 21:03:45 +0000
Message-ID: <392228.rc2029431730@nixpkgs.nixlore.dev>
In-Reply-To: <392228.rc2020235711@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev> <392228.rc2020235711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#discussion_r2029431730
X-GitHub-Login: thomie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -257,8 +257,10 @@ let
> [...]
>      (enableFeature enableStaticLibraries "static")
>      (enableFeature enableSharedExecutables "executable-dynamic")
> -    (enableFeature doCheck "tests")
> -    (enableFeature doBenchmark "benchmarks")
> +    # "--enable-tests/--enable-benchmarks are incompatible with explicitly
> +    # specifying a component to configure."
> +    (enableFeature (doCheck && buildTarget == "") "tests")
> +    (enableFeature (doBenchmark && buildTarget == "") "benchmarks")

Yes they will run, but you do need to list the tests in your `buildTarget` (as in the `hercules-ci-agent` example).

If you don't list them in your `buildTarget` then the checkPhase will fail with "Error: Setup: No test suites enabled." (before these changes, it would fail with "cannot execute: required file not found").
