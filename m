From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Thu, 06 Feb 2025 09:31:36 +0000
Message-ID: <379406.rc1944394676@nixpkgs.nixlore.dev>
In-Reply-To: <379406.patch.120cb83d3bd8@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev> <379406.patch.120cb83d3bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#discussion_r1944394676
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -4,92 +4,153 @@
> [...]
> +    ++ lib.optionals withP4est [
>        "--with-p4est=1"
>        "--with-zlib-include=${zlib.dev}/include"
> -      "--with-zlib-lib=-L${zlib}/lib -lz"
> -    )
> -  '' + lib.optionalString hdf5-support ''
> -    configureFlagsArray+=(
> +      "--with-zlib-lib=[-L${zlib}/lib,-lz]"

```suggestion
      "--with-zlib-lib=[-L${lib.getLib zlib}/lib,-lz]"
```
