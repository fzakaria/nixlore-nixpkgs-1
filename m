From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcdffortran: fix darwin build
Date: Sat, 18 May 2024 22:46:18 +0000
Message-ID: <312683.rc1605907568@nixpkgs.nixlore.dev>
In-Reply-To: <312683.patch.d3e038ca912b@nixpkgs.nixlore.dev>
References: <312683@nixpkgs.nixlore.dev> <312683.patch.d3e038ca912b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312683#discussion_r1605907568
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/netcdf-fortran/default.nix b/pkgs/development/libraries/netcdf-fortran/default.nix
> @@ -12,7 +12,12 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ netcdf hdf5 curl ]
> -    ++ lib.optional stdenv.isDarwin CoreFoundation;
> +    ++ lib.optionals stdenv.isDarwin [
> +      CoreFoundation
> +      CoreServices
> +      SystemConfiguration
> +    ];
> +  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin ("-F${CoreServices}/Library/Frameworks -F${SystemConfiguration}/Library/Frameworks");

```suggestion
  env.NIX_LDFLAGS = toString (lib.optionals stdenv.isDarwin [
    "-F${CoreServices}/Library/Frameworks"
    "-F${SystemConfiguration}/Library/Frameworks"
  ]);
```
