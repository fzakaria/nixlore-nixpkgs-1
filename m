From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.{importCargoLock, fetchCargoVendor}: remove broken symlinks before copying tree
Date: Thu, 27 Feb 2025 21:22:42 +0000
Message-ID: <379049.rc1974354289@nixpkgs.nixlore.dev>
In-Reply-To: <379049.patch.a057bd5b0c16@nixpkgs.nixlore.dev>
References: <379049@nixpkgs.nixlore.dev> <379049.patch.a057bd5b0c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379049#discussion_r1974354289
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -195,7 +195,7 @@ let
>          echo Found crate ${pkg.name} at $crateCargoTOML
>          tree=$(dirname $crateCargoTOML)
>  
> -        cp -prvL "$tree/" $out
> +        ${python3}/bin/python -c 'import sys; import shutil; shutil.copytree(sys.argv[1], sys.argv[2], ignore_dangling_symlinks=True)' "$tree" "$out"

Perhaps you could use `python3Packages.python` instead of `python3` to not have to change to the first line of the file.
