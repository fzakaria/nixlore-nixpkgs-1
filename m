From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] adios2: doCheck with ctestCheckHook
Date: Fri, 06 Jun 2025 23:04:58 +0000
Message-ID: <414597.rc2133050500@nixpkgs.nixlore.dev>
In-Reply-To: <414597.rc2133026496@nixpkgs.nixlore.dev>
References: <414597@nixpkgs.nixlore.dev> <414597.rc2133026496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414597#discussion_r2133050500
X-GitHub-Login: qbisi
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

I was meant to use ctestCheckHook to disable some tests failure on x86_64-linux platform, however i managed to fix thouse tests failure. I am opening this pr to see if there exist any tests failure on other platform and would like to disable thouse test failure.
