From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sat, 09 Mar 2024 17:52:29 +0000
Message-ID: <286822.rc1518633747@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1515276973@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1515276973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1518633747
X-GitHub-Login: teto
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

agreed. This helps discriminate what package to bring into LUA_PATH (otherwise LUA_PATH grows too big) but it was buggy and that commit didn't improve the situation. I've removed the commit, it was buggy and added to confusion. Let's do a better thing in a future PR, for instance just add derivation to LUA_PATH if derivation contains lua files.
