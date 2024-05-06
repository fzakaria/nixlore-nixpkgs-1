From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: build on js backend of ghc 9.8
Date: Mon, 06 May 2024 21:02:44 +0000
Message-ID: <309650.rc1591553186@nixpkgs.nixlore.dev>
In-Reply-To: <309650.patch.b18a187343ea@nixpkgs.nixlore.dev>
References: <309650@nixpkgs.nixlore.dev> <309650.patch.b18a187343ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309650#discussion_r1591553186
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
> @@ -36,6 +37,8 @@ let
>      compilerConfig
>      packageSetConfig
>      overrides
> +  ] ++ lib.optionals stdenv.targetPlatform.isGhcjs [
> +    (configurationJS { inherit pkgs haskellLib; })

I tried to add this before, alongside the other `platformConfigurations`, but the overrides would get lost as `configuration-ghc-9.8.nix`  (passed in `compilerConfig`) would then reset to `null` or overwrite due to picking the most-recent hackage version.
