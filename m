From: "davidducos" <davidducos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mydumper: 0.14.1-1 -> 0.16.9-1
Date: Tue, 12 Nov 2024 11:31:36 +0000
Message-ID: <325566.rc1837944938@nixpkgs.nixlore.dev>
In-Reply-To: <325566@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566#discussion_r1837944938
X-GitHub-Login: davidducos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/mydumper/default.nix b/pkgs/tools/backup/mydumper/default.nix
> @@ -1,43 +1,81 @@
> [...]
> -  ];
> +    zlib zstd util-linux
> +  ] ++ lib.optionals stdenv.isLinux [ libselinux libsepol ];
>  
>    cmakeFlags = [
>      "-DCMAKE_SKIP_BUILD_RPATH=ON"
>      "-DMYSQL_INCLUDE_DIR=${lib.getDev libmysqlclient}/include/mysql"
>      "-DWITH_ZSTD=ON"

This `     "-DWITH_ZSTD=ON"` can be removed, it is not used anymore
