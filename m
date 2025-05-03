From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sat, 03 May 2025 08:20:57 +0000
Message-ID: <401753.rc2072348681@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2072049039@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2072049039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2072348681
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gz-cmake
> +  ];
> +
> +  buildInputs = [

problem is, If I try calling `pybind11`, the following happens:
```sh
error:
       … while calling the 'abort' builtin
         at /nix/store/y4kpggqfiwxajb9ghffbbmhzdcmhrp46-source/lib/customisation.nix:312:7:
          311|     else
          312|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          313|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "pybind11" at /nix/store/y4kpggqfiwxajb9ghffbbmhzdcmhrp46-source/pkgs/by-name/gz/gz-math/package.nix:13'
```
