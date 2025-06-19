From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil-unstable: unstable-2023-12-06 -> unstable-2025-05-13
Date: Thu, 19 Jun 2025 19:53:14 +0000
Message-ID: <414581.rc2157586755@nixpkgs.nixlore.dev>
In-Reply-To: <414581.patch.683935323935@nixpkgs.nixlore.dev>
References: <414581@nixpkgs.nixlore.dev> <414581.patch.683935323935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414581#discussion_r2157586755
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
> @@ -91,28 +94,31 @@ stdenv.mkDerivation rec {
> [...]
> +      export GERBIL_PATH=$PWD/lib
> +      export PATH=$PWD/bin:$PATH
> +      ${gambit-support.export-gambopt gambit-params}
> +
> +      # Build, replacing make by build.sh
> +      ( cd src && sh build.sh )
> +    ''
> +    + lib.optionalString (!(lib.hasPrefix "unstable" version)) ''

And this one too.
