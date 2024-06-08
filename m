From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sat, 08 Jun 2024 14:47:45 +0000
Message-ID: <302759.rc1632055801@nixpkgs.nixlore.dev>
In-Reply-To: <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1632055801
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -63,9 +64,13 @@ buildPythonPackage rec {
>      substituteInPlace setup.py \
>        --replace "self._download_and_extract_local_driver(base_wheel_bundles)" ""
>  
> +    # Set the correct nodejs path
> +    substituteInPlace playwright/_impl/_driver.py \
> +      --replace "@nodejs@" "${nodejs}/bin/node"

dont you get warnings there ? should be a variant like `--replace-fail`
