From: "thomie" <thomie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Sat, 22 Mar 2025 23:39:53 +0000
Message-ID: <392228.rc2008972593@nixpkgs.nixlore.dev>
In-Reply-To: <392228.patch.9abc2f3fe6ca@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev> <392228.patch.9abc2f3fe6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#discussion_r2008972593
X-GitHub-Login: thomie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -653,7 +664,9 @@ stdenv.mkDerivation ({
>        mkdir -p "$packageConfDir"
>        ${setupCommand} register --gen-pkg-config=$packageConfFile
>        if [ -d "$packageConfFile" ]; then
> -        mv "$packageConfFile/"* "$packageConfDir"
> +        for file in "$packageConfFile/"*; do
> +          mv "$file" "$packageConfDir"
> +        done

`packageConfFile` can be an empty directory, so `mv "$packageConfFile/"* "$packageConfDir"` would fail.
