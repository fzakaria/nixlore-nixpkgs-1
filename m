From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 23:06:36 +0000
Message-ID: <286822.rc1515267412@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1515267412
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -42,34 +42,50 @@ stdenv.mkDerivation (finalAttrs:
> [...]
> +    "share/lua/${luaversion}/?/init.lua"
> +  ]
> +  ++ lib.optionals (lib.versionAtLeast self.luaversion "5.3") [
> +    "./?.lua"
> +    "./?/init.lua"
> +    "lib/lua/${luaversion}/?.lua"
> +    "lib/lua/${luaversion}/?/init.lua"
> +  ];

1. now that we're not overriding LUA_PATH_DEFAULT, we don't need to handle relative module paths in nix, since we aren't overriding the part of luaconf.h that already handles this
2. this is repeating the mistake i mentioned in #293832
3. this is wrong, lua 5.1 also has `./?.lua` in its path, just not `./?/init.lua`
