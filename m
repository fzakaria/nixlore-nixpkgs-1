From: "sgrb" <sgrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: build fixes for ghcjs platform
Date: Mon, 15 Apr 2024 17:05:58 +0000
Message-ID: <304325.rc1566173072@nixpkgs.nixlore.dev>
In-Reply-To: <304325.patch.e9a9a3adfe2f@nixpkgs.nixlore.dev>
References: <304325@nixpkgs.nixlore.dev> <304325.patch.e9a9a3adfe2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304325#discussion_r1566173072
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -315,7 +317,7 @@ let
>      optionals doBenchmark benchmarkToolDepends;
>    nativeBuildInputs =
>      [ ghc removeReferencesTo ] ++ optional (allPkgconfigDepends != []) (assert pkg-config != null; pkg-config) ++
> -    setupHaskellDepends ++ collectedToolDepends;
> +    setupHaskellDepends ++ collectedToolDepends ++ optional stdenv.hostPlatform.isGhcjs nodejs;

nodejs is needed for TemplateHaskell to work, since it needs to execute compiled code at compile-time.
