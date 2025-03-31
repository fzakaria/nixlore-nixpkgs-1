From: "thomie" <thomie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Mon, 31 Mar 2025 07:15:14 +0000
Message-ID: <392228.rc2020510695@nixpkgs.nixlore.dev>
In-Reply-To: <392228.rc2020235711@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev> <392228.rc2020235711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#discussion_r2020510695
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


> Hm, silently disabling the tests feels odd to me.

Note that this change does not disable the tests, it merely disables configuring the tests with `--enable-tests` when a `buildTarget` is set.

> How about changing the default values for doCheck and doBenchmark to be false when a buildTarget is set, instead? Then, they could still be overwritten.

No I don't think that works.

`doCheck` currently does 2 things:
- configure the haskell package with `--enable-tests`
- tell nix to run the `checkPhase`

Say a package sets some `buildTarget` (including a test-suite), and explicitly sets `doCheck=True`.

With your suggestion, we would still pass `--enable-tests` together with the `buildTarget` to `Setup --configure`, and Cabal would complain about incompatible options.

On the other hand, if the package sets the same `buildTarget` (including a test-suite) but doesn't override `doCheck`, then the test-suite would never run.

>(It is possible to specify the build target in a way that would include the tests, right?)

Yes, see for example here: https://github.com/NixOS/nixpkgs/blob/49ca8bcb4d7637abc0318918a7f461fb7415c7b5/pkgs/development/tools/continuous-integration/hci/default.nix#L26
