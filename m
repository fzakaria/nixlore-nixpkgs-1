From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] adios2: doCheck with ctestCheckHook
Date: Fri, 06 Jun 2025 22:54:02 +0000
Message-ID: <414597.rc2133026496@nixpkgs.nixlore.dev>
In-Reply-To: <414597.patch.cda68052152b@nixpkgs.nixlore.dev>
References: <414597@nixpkgs.nixlore.dev> <414597.patch.cda68052152b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414597#discussion_r2133026496
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
> @@ -88,47 +101,97 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  pytestFlagsArray = [
> -    "../testing/adios2/python/Test*.py"
> -  ];
> +  __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck && mpiSupport;
> +
> +  nativeCheckInputs = [
> +    python3Packages.python
> +    ctestCheckHook

I think you'd also need to use `dontUseNinjaCheck = true` for the hook to work, since the derivation uses ninja.

Worth noting though that there doesn't seem to be a use-case for it  here. `enableParallelChecking` also works with plain make/ninja check phase since CMake hook also sets `CTEST_PARALLEL_LEVEL` env variable and that gets picked up by ctest. Its primary use is to pass additional flags / selectively disable tests in a more ergonomic manner.
