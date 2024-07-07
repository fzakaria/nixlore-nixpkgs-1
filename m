From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mysql-shell-innovation: 8.4.0 -> 9.0.0,mysql-shell_8: init at 8.4.1,mysql-shell: point to mysql-shell_8
Date: Sun, 07 Jul 2024 14:45:50 +0000
Message-ID: <324270.rc1667708860@nixpkgs.nixlore.dev>
In-Reply-To: <324270.patch.4d29aa8d5245@nixpkgs.nixlore.dev>
References: <324270@nixpkgs.nixlore.dev> <324270.patch.4d29aa8d5245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324270#discussion_r1667708860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/8.nix b/pkgs/development/tools/mysql-shell/8.nix
> @@ -34,41 +33,49 @@
> [...]
> +    ./no-openssl-bundling.patch
> +  ];
> +
>    postPatch = ''
> -    substituteInPlace ../mysql/cmake/libutils.cmake --replace /usr/bin/libtool libtool
> -    substituteInPlace ../mysql/cmake/os/Darwin.cmake --replace /usr/bin/libtool libtool
> +    substituteInPlace ../mysql/cmake/libutils.cmake --replace-quiet /usr/bin/libtool libtool
> +    substituteInPlace ../mysql/cmake/os/Darwin.cmake --replace-quiet /usr/bin/libtool libtool

```suggestion
    substituteInPlace ../mysql/cmake/libutils.cmake --replace-fail /usr/bin/libtool libtool
    substituteInPlace ../mysql/cmake/os/Darwin.cmake --replace-fail /usr/bin/libtool libtool
```
