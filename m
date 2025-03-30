From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Sun, 30 Mar 2025 20:13:20 +0000
Message-ID: <305958.rc2020242841@nixpkgs.nixlore.dev>
In-Reply-To: <305958.patch.074ab499fa30@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev> <305958.patch.074ab499fa30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#discussion_r2020242841
X-GitHub-Login: wolfgangwalther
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

Maybe it's better to put the logic into `doCheck = ..`?

The current approach imho leads to having the *default* checkPhase, so at a minimum we'll get some log output, but depending on the source repo, possibly even something that is run via Makefile or so?
