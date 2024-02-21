From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 21 Feb 2024 22:47:39 +0000
Message-ID: <286822.rc1498406042@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1491735245@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1491735245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1498406042
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -79,9 +81,9 @@ stdenv.mkDerivation rec {
>      {
>        echo -e '
>          #undef  LUA_PATH_DEFAULT
> -        #define LUA_PATH_DEFAULT "./share/lua/${luaversion}/?.lua;./?.lua;./?/init.lua"
> +        #define LUA_PATH_DEFAULT "./?.lua;./share/lua/${luaversion}/?.lua;./share/lua/${luaversion}/?/init.lua;"

interesting, I guess I will check in ubuntu containers the actual values and have those values set in the interpreter rather than luaLib now that we have structured envs (or if you beat me to it, you seem knowledgeable and enthusiastic about the lua ecosystem ;) ).
