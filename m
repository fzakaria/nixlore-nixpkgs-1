From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 23:20:16 +0000
Message-ID: <286822.rc1515276973@nixpkgs.nixlore.dev>
In-Reply-To: <286822.r1920992818@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.r1920992818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1515276973
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lib.nix b/pkgs/development/lua-modules/lib.nix
> @@ -22,13 +22,8 @@ rec {
> [...]
> -    "share/lua/${lua.luaversion}/?.lua"
> -    "share/lua/${lua.luaversion}/?/init.lua"
> -  ];
> -  luaCPathList = [
> -    "lib/lua/${lua.luaversion}/?.so"
> -  ];
> +  luaPathList = lua.LUA_PATH_PATTERN;
> +  luaCPathList = lua.LUA_CPATH_PATTERN;

do we even know what there are used for?  at the very least there should be a comment explaining their purpose.
