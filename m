From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libblake3: fix FreeBSD cross-compile builds
Date: Thu, 24 Apr 2025 03:31:06 +0000
Message-ID: <401250.rc2057384294@nixpkgs.nixlore.dev>
In-Reply-To: <401250.patch.3e5422c2e703@nixpkgs.nixlore.dev>
References: <401250@nixpkgs.nixlore.dev> <401250.patch.3e5422c2e703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401250#discussion_r2057384294
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -44,11 +44,11 @@ stdenv.mkDerivation rec {
> [...]
> -  cmakeFlags = [
> -    # Skip tests to work around https://github.com/uxlfoundation/oneTBB/issues/1695
> -    (lib.cmakeBool "TBB_TEST" (!stdenv.hostPlatform.isWindows))
> +    (fetchpatch {
> +      name = "fix-tbb-freebsd-and-windows-tests.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/uxlfoundation/oneTBB/pull/1696.patch";
> +      hash = "sha256-yjX2FkOK8bz29a/XSA7qXgQw9lxzx8VIgEBREW32NN4=";
> +    })

Can you do this to the newer TBB too?
