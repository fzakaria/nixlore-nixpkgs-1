From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-fortran: move F90 mod files to dev; and remove refs to gfortran
Date: Mon, 03 Jun 2024 08:29:12 +0000
Message-ID: <316430.rc1624010367@nixpkgs.nixlore.dev>
In-Reply-To: <316430.rc1623984312@nixpkgs.nixlore.dev>
References: <316430@nixpkgs.nixlore.dev> <316430.rc1623984312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316430#discussion_r1624010367
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -103,6 +103,13 @@ stdenv.mkDerivation rec {
>        mv "$file" "''${file%%-shared}"
>      done
>      popd
> +  '' + lib.optionalString fortranSupport
> +  ''
> +    mkdir -p $dev/include
> +    cp $out/mod/shared/* $dev/include

Yes, it can be replaced. Thanks.
