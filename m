From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elm: refactor file structure
Date: Thu, 28 Mar 2024 18:08:34 +0000
Message-ID: <299780.rc1543413298@nixpkgs.nixlore.dev>
In-Reply-To: <299780.rc1543330897@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev> <299780.rc1543330897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780#discussion_r1543413298
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format.nix
> @@ -24,18 +24,8 @@ mkDerivation rec {
> [...]
> -    mkdir -p ./generated
> -    cat <<EOHS > ./generated/Build_elm_format.hs
> -    module Build_elm_format where
> -
> -    gitDescribe :: String
> -    gitDescribe = "${version}"
> -    EOHS
> -  '';

We're still applying this, but in the override instead, to keep this file as clean as cabal2nix generated.
