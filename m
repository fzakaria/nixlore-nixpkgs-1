From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Thu, 14 Mar 2024 22:51:41 +0000
Message-ID: <286822.rc1525576618@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1525515989@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1525515989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1525576618
X-GitHub-Login: lolbinarycat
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

hmm, if it differs per-version that might make the tests significantly more complicated.  maybe we could just strip leading and trailing `;` in lua via gsub?  we'll see what ofborg says first.
