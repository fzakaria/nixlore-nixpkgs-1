From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mysql-shell-innovation: 8.4.0 -> 9.0.0,mysql-shell_8: init at 8.4.1,mysql-shell: point to mysql-shell_8
Date: Mon, 08 Jul 2024 04:47:11 +0000
Message-ID: <324270.rc1667986707@nixpkgs.nixlore.dev>
In-Reply-To: <324270.rc1667708811@nixpkgs.nixlore.dev>
References: <324270@nixpkgs.nixlore.dev> <324270.rc1667708811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324270#discussion_r1667986707
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/8.nix b/pkgs/development/tools/mysql-shell/8.nix
> @@ -95,22 +102,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DWITH_ZLIB=system"
> -    "-DWITH_PROTOBUF=${protobuf}"
> -    "-DHAVE_PYTHON=1"
> -  ];
> +    cmakeFlagsArray+=(
> +      "-DMYSQL_SOURCE_DIR=''${NIX_BUILD_TOP}/mysql"
> +      "-DMYSQL_BUILD_DIR=''${NIX_BUILD_TOP}/mysql/build"
> +      "-DMYSQL_CONFIG_EXECUTABLE=''${NIX_BUILD_TOP}/mysql/build/scripts/mysql_config"

MySQL Shell 8.4 introduced some changes to CMake (the specifics are unclear to me). Using the original relative paths no longer works for compilation. I tried making some adjustments, but none were successful.
