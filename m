From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {luaPackages, vimPlugins}: update on 2024-11-26
Date: Tue, 26 Nov 2024 19:19:56 +0000
Message-ID: <359373.rc1859111809@nixpkgs.nixlore.dev>
In-Reply-To: <359373.patch.da35acc93daf@nixpkgs.nixlore.dev>
References: <359373@nixpkgs.nixlore.dev> <359373.patch.da35acc93daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359373#discussion_r1859111809
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -349,9 +349,8 @@ in
>  
>      luarocksConfig = lib.recursiveUpdate oa.luarocksConfig {
>        variables = {
> -        # Can't just be /include and /lib, unfortunately needs the trailing 'mysql'
> -        MYSQL_INCDIR = "${libmysqlclient.dev}/include/mysql";
> -        MYSQL_LIBDIR = "${libmysqlclient}/lib/mysql";
> +        MYSQL_INCDIR = "${libmysqlclient.dev}/include/";
> +        MYSQL_LIBDIR = "${libmysqlclient}/lib/";

@teto looks like this needed to be changed in this bump, it couldn't find what it needed until i removed the trailing `mysql`
