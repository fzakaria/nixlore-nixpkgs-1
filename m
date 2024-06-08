From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sat, 08 Jun 2024 14:47:52 +0000
Message-ID: <302759.rc1632055814@nixpkgs.nixlore.dev>
In-Reply-To: <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1632055814
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -63,9 +64,13 @@ buildPythonPackage rec {
> [...]
> +    # Set the correct nodejs path
> +    substituteInPlace playwright/_impl/_driver.py \
> +      --replace "@nodejs@" "${nodejs}/bin/node"
> +
>      # Set the correct driver path with the help of a patch in patches
>      substituteInPlace playwright/_impl/_driver.py \
> -      --replace "@driver@" "${driver}/bin/playwright"
> +      --replace "@driver@" "${driver}/cli.js"

same
