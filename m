From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duckdb: add maintainer; fix: cross, cmake install dirs; remove update script
Date: Thu, 13 Jun 2024 00:36:03 +0000
Message-ID: <319030.rc1637306327@nixpkgs.nixlore.dev>
In-Reply-To: <319030.rc1636454561@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev> <319030.rc1636454561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030#discussion_r1637306327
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

- PR to use GNUInstallDirs merged https://github.com/duckdb/duckdb/pull/12509 so can remove this whole block next release
