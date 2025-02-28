From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.{importCargoLock, fetchCargoVendor}: remove broken symlinks before copying tree
Date: Fri, 28 Feb 2025 04:43:35 +0000
Message-ID: <379049.rc1974763061@nixpkgs.nixlore.dev>
In-Reply-To: <379049.rc1974354289@nixpkgs.nixlore.dev>
References: <379049@nixpkgs.nixlore.dev> <379049.rc1974354289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379049#discussion_r1974763061
X-GitHub-Login: rolfschr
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

:+1: Done.
