From: "thomie" <thomie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Sun, 23 Mar 2025 11:06:22 +0000
Message-ID: <392228.rc2009079658@nixpkgs.nixlore.dev>
In-Reply-To: <392228.patch.9abc2f3fe6ca@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev> <392228.patch.9abc2f3fe6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#discussion_r2009079658
X-GitHub-Login: thomie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -653,7 +656,13 @@ stdenv.mkDerivation ({
> [...]
> -        mv "$packageConfFile/"* "$packageConfDir"
> +        ${if (buildTarget == "")
> +        then ''mv "$packageConfFile/"* "$packageConfDir"''
> +        else ''
> +          for file in "$packageConfFile/"*; do
> +            mv "$file" "$packageConfDir"
> +          done
> +        ''}

This ugly if/else is here to prevent rebuilding too many packages. It's from the 4th commit: "haskell-generic-build: try to prevent mass rebuild". It should probably not be merged?
