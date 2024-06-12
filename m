From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duckdb: add maintainer; fix: cross, cmake install dirs; remove update script
Date: Wed, 12 Jun 2024 15:27:48 +0000
Message-ID: <319030.rc1636685859@nixpkgs.nixlore.dev>
In-Reply-To: <319030.rc1636454561@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev> <319030.rc1636454561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030#discussion_r1636685859
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
> @@ -1,56 +1,83 @@
> [...]
> -  postInstall = ''
> -    mkdir -p $lib
> -    mv $out/lib $lib
> +  preConfigure = ''
> +    cmakeFlagsArray+=( "-DDUCKDB_EXTENSION_CONFIGS=$PWD/.github/config/in_tree_extensions.cmake" )
> +    cmakeFlagsArray+=( "-DINSTALL_BIN_DIR=$out/bin" )
> +    cmakeFlagsArray+=( "-DINSTALL_INCLUDE_DIR=$dev/include" )
> +    cmakeFlagsArray+=( "-DINSTALL_LIB_DIR=$lib/lib" )

thx. i opted not to use `placeholder "xxx"` because i had to use `cmakeFlagsArray` already for a different flag and using env variables means that the build can run locally under nix-shell if out, dev and lib are re-defined to a writable location whereas `placeholcer` will always point to the nix store and break local builds.
