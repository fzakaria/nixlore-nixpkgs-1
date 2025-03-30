From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Sun, 30 Mar 2025 19:38:51 +0000
Message-ID: <392228.rc2020236620@nixpkgs.nixlore.dev>
In-Reply-To: <392228.rc2009079658@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev> <392228.rc2009079658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#discussion_r2020236620
X-GitHub-Login: wolfgangwalther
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

Yeah, we don't need to merge the last commit, we are rebuilding everything anyway on current `haskell-updates`.
