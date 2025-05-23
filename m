From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Fri, 23 May 2025 11:34:42 +0000
Message-ID: <305958.rc2104402951@nixpkgs.nixlore.dev>
In-Reply-To: <305958.rc2020242841@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev> <305958.rc2020242841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#discussion_r2104402951
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -565,7 +570,9 @@ stdenv.mkDerivation ({
>    # Run test suite(s) and pass `checkFlags` as well as `checkFlagsArray`.
>    # `testFlags` are added to `checkFlagsArray` each prefixed with
>    # `--test-option`, so Cabal passes it to the underlying test suite binary.
> -  checkPhase = ''
> +  # Unless `enableSeparateTestOutput` is set, in which case the test suites are
> +  # run in a separate derivation in `passthru.test`.
> +  ${if enableSeparateTestOutput then null else "checkPhase"} = ''

`doCheck` is about whether we want to enable test suites at configure time. I have simply removed this line instead. While strange, a user could conceivably want to both run the checks in the main derivation and the separate one. So if they don't want it run in the main checkPhase then they should disable that separately. I'm not 100% sure if this is the right way to go, but it seems like the option that makes the fewest assumptions
