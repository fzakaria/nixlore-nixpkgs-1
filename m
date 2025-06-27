From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Minimal: remove dependency on pkg-config + add withMinimal flag
Date: Fri, 27 Jun 2025 21:26:03 +0000
Message-ID: <417581.rc2172893410@nixpkgs.nixlore.dev>
In-Reply-To: <417581.patch.5902bcf13c25@nixpkgs.nixlore.dev>
References: <417581@nixpkgs.nixlore.dev> <417581.patch.5902bcf13c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417581#discussion_r2172893410
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -200,11 +209,11 @@ let
>      [
>        nukeReferences
>      ]
> -    ++ optionals (!stdenv.hostPlatform.isDarwin) [
> +    ++ optionals (!stdenv.hostPlatform.isDarwin && !withMinimal) [
>        autoconf-archive # needed for AX_CHECK_COMPILE_FLAG
>        autoreconfHook
>      ]

Have you checked `python3Minimal` still builds on Darwin with this change? (I can test it if not.)

Edit: Er, sorry, mentally inverted the conditional.
