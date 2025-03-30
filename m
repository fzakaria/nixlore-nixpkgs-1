From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Sun, 30 Mar 2025 19:33:37 +0000
Message-ID: <392228.rc2020235711@nixpkgs.nixlore.dev>
In-Reply-To: <392228.patch.9abc2f3fe6ca@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev> <392228.patch.9abc2f3fe6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#discussion_r2020235711
X-GitHub-Login: wolfgangwalther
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

Hm, silently disabling the tests feels odd to me.

How about changing the default values for `doCheck` and `doBenchmark` to be false when a `buildTarget` is set, instead? Then, they could still be overwritten.

(It is possible to specify the build target in a way that would include the tests, right?)
