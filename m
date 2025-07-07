From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Mon, 07 Jul 2025 21:52:31 +0000
Message-ID: <422342.rc2191064052@nixpkgs.nixlore.dev>
In-Reply-To: <422342.patch.7b5b5fe515d4@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev> <422342.patch.7b5b5fe515d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#discussion_r2191064052
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
> @@ -23,18 +23,9 @@ let
> [...]
> -  prologue =
> -    if !isGhcjs then
> -      "${ghcDocLibDir}/prologue.txt"
> -    else
> -      writeText "ghcjs-prologue.txt" ''
> -        This index includes documentation for many Haskell modules.
> -      '';
> +  haddockExe = "haddock";

Do we still need `haddockExe` at all, if it's constant?
