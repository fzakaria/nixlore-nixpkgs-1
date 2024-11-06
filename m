From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/by-name/[ab].+: migrate to new apple sdk
Date: Wed, 06 Nov 2024 23:51:30 +0000
Message-ID: <354097.rc1831865849@nixpkgs.nixlore.dev>
In-Reply-To: <354097.patch.d27020a7b1f4@nixpkgs.nixlore.dev>
References: <354097@nixpkgs.nixlore.dev> <354097.patch.d27020a7b1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354097#discussion_r1831865849
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agate/package.nix b/pkgs/by-name/ag/agate/package.nix
> @@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
>      [ openssl ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        libiconv
> -      darwin.apple_sdk.frameworks.Security
> +      apple-sdk_11

This does not seem correct: the original package didn’t override the SDK at all, and `apple-sdk_11` is not the default on `x86_64-darwin`. If you want the default SDK, you don’t need to specify anything; non‐overridden `darwin.apple_sdk.frameworks.*` inputs in `by-name` should simply be dropped entirely. `libiconv` too.

Most likely the OpenSSL dependency is not used on Darwin, so it should instead be `buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];`, but as that was a pre‐existing problem it’s not a blocker for this PR.
