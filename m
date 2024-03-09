From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sat, 09 Mar 2024 22:03:30 +0000
Message-ID: <286822.rc1518671374@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1515276973@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1515276973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1518671374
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

> This helps discriminate what package to bring into LUA_PATH

no, `lua*.LuaPathSearchPaths` does that, or more precisely, the arguments to luaPackages.lua-setup-hook.

> I've removed the commit, it was buggy and added to confusion.

what commit? this was already part of the functionality of nixpkgs.

> for instance just add derivation to LUA_PATH if derivation contains lua files.

this seems like a horrible idea.  you'd eventually end up with serious namespace pollution issues where you're importing the guts of some lua program into your local namespace.

there's a reason the envHook prefix system exists.
