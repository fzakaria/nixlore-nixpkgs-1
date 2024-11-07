From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/by-name/[ab].+: migrate to new apple sdk
Date: Thu, 07 Nov 2024 00:04:31 +0000
Message-ID: <354097.rc1831875684@nixpkgs.nixlore.dev>
In-Reply-To: <354097.rc1831865849@nixpkgs.nixlore.dev>
References: <354097@nixpkgs.nixlore.dev> <354097.rc1831865849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354097#discussion_r1831875684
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

Looks good to me. Any time we’re conditionalizing `openssl` on not‐Darwin we’ll need to check it still builds (some things *do* want OpenSSL on Darwin, especially if they’re not already including the `Security` framework), but just removing the frameworks and `libiconv` should be the way to go for anything that doesn’t specifically override the version currently.
