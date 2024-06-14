From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: build on js backend of ghc 9.8
Date: Fri, 14 Jun 2024 19:28:33 +0000
Message-ID: <309650.rc1640254237@nixpkgs.nixlore.dev>
In-Reply-To: <309650.rc1637185899@nixpkgs.nixlore.dev>
References: <309650@nixpkgs.nixlore.dev> <309650.rc1637185899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309650#discussion_r1640254237
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
> @@ -36,6 +37,8 @@ let
>      compilerConfig
>      packageSetConfig
>      overrides
> +  ] ++ lib.optionals stdenv.hostPlatform.isGhcjs [
> +    (configurationJS { inherit pkgs haskellLib; })

Agreed. This now works, as per: https://github.com/NixOS/nixpkgs/pull/309650#discussion_r1640253924
