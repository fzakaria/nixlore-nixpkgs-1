From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 01:48:31 +0000
Message-ID: <365057.rc1927975351@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927975351
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
> @@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
>        {
>          NIX_LDFLAGS = "--undefined-version";
>        }
> -    // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
> +    // lib.optionalAttrs (stdenv.cc.isClang && !stdenv.hostPlatform.isDarwin) {

This package isn’t supported on Darwin anyway, but what’s this about? I don’t see any `secure_getenv`‐related error in the CI run linked from the original PR, or any reason why the check would fail. Maybe it can just be dropped?
