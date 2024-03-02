From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: refactor to reduce downstream closure size
Date: Sat, 02 Mar 2024 01:13:34 +0000
Message-ID: <277224.rc1509784212@nixpkgs.nixlore.dev>
In-Reply-To: <277224.rc1509147245@nixpkgs.nixlore.dev>
References: <277224@nixpkgs.nixlore.dev> <277224.rc1509147245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277224#discussion_r1509784212
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -85,10 +87,33 @@ stdenv.mkDerivation rec {
> [...]
> +    moveToOutput 'bin/' "''${!outputBin}"
>      moveToOutput 'bin/h5cc' "''${!outputDev}"
>      moveToOutput 'bin/h5c++' "''${!outputDev}"
>      moveToOutput 'bin/h5fc' "''${!outputDev}"
>      moveToOutput 'bin/h5pcc' "''${!outputDev}"
> +    moveToOutput 'bin/h5hlcc' "''${!outputDev}"
> +    moveToOutput 'bin/h5hlc++' "''${!outputDev}"
> +  '' ++ lib.optionalString enableShared

Oops, fixed
