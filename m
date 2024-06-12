From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: build on js backend of ghc 9.8
Date: Wed, 12 Jun 2024 17:17:57 +0000
Message-ID: <309650.rc1636837620@nixpkgs.nixlore.dev>
In-Reply-To: <309650.rc1591553186@nixpkgs.nixlore.dev>
References: <309650@nixpkgs.nixlore.dev> <309650.rc1591553186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309650#discussion_r1636837620
X-GitHub-Login: maralorn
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

I don’t get it. there do not seem to be conflicting overrides for the packages in ghcjs-9.x.nix after the changes you are making. Are you sure this doesn’t work?
