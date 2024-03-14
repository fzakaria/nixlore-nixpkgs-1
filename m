From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Thu, 14 Mar 2024 22:36:42 +0000
Message-ID: <286822.rc1525567844@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1525515989@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1525515989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1525567844
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/tests/default.nix b/pkgs/development/interpreters/lua-5/tests/default.nix
> @@ -18,29 +15,43 @@ let
> [...]
> -      golden_LUA_PATH='./share/lua/${lua.luaversion}/?.lua;./?.lua;./?/init.lua'
> -
> -      assertStringContains "$generated" "$golden_LUA_PATH"
> +      echo "lua: ${lua}"
> +      echo "${golden_LUA_PATH}"
> +      assertStringEqual "$generated" "${golden_LUA_PATH}"
> +      export LUA_PATH=";;"
> +      assertStringEqual "$generated" "${golden_LUA_PATH}"

well spotted ! This makes sense. Rebasing on your fix showed the test was broken.

I've updated the commit as you suggested with this additional commit message:
```
    when LUA_PATH contains `;;`, it is replaced by `;LUA_PATH_DEFAULT;` in
    lua 5.1:
    Updated https://github.com/lua/lua/blob/69ea087dff1daba25a2000dfb8f1883c17545b7a/loadlib.c#L599
    More recent versions might be smarter ?
    https://github.com/lua/lua/blob/65b07dd53d7938a60112fc4473f5cad3473e3534/loadlib.c#L301
```
