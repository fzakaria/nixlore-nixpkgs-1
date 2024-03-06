From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 23:07:14 +0000
Message-ID: <286822.rc1515267890@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1515267890
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -42,34 +42,50 @@ stdenv.mkDerivation (finalAttrs:
> [...]
> +    "./?.so"
> +  ];
> +
>    setupHook = luaPackages.lua-setup-hook
> -    finalAttrs.LuaPathSearchPaths
> -    finalAttrs.LuaCPathSearchPaths;
> +    finalAttrs.LUA_PATH_PATTERN
> +    finalAttrs.LUA_CPATH_PATTERN;

this makes #293832 worse
