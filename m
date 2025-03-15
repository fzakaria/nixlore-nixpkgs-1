From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.{fetchCargoVendor,importCargoLock}: fix dereferencing logic
Date: Sat, 15 Mar 2025 18:03:32 +0000
Message-ID: <390171.rc1997164359@nixpkgs.nixlore.dev>
In-Reply-To: <390171.patch.6be5a5d51ed9@nixpkgs.nixlore.dev>
References: <390171@nixpkgs.nixlore.dev> <390171.patch.6be5a5d51ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390171#discussion_r1997164359
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -195,7 +195,7 @@ let
>          echo Found crate ${pkg.name} at $crateCargoTOML
>          tree=$(dirname $crateCargoTOML)
>  
> -        ${python3Packages.python.interpreter} -c 'import sys, shutil; shutil.copytree(sys.argv[1], sys.argv[2], ignore_dangling_symlinks=True)' "$tree" "$out"
> +        cp -prvL "$tree" "$out"

As per this [comment](https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2669982763), maybe rather use `cp --preserve=mode,ownership,timestamps --recursive --verbose --derefence`.
