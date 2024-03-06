From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 19:08:07 +0000
Message-ID: <286822.c1981591531@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1981591531
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto 


> My last problem is that now that I include `./?.lua` in the pattern, the setup hook includes every derivation in LUA_PATH 

you shouldn't need to include `./?.lua` in the pattern, since it should be in LUA_PATH_DEFAULT, not in $LUA_PATH, and certainly not in `LuaPathSearchPaths`. (these *should* be seperate, LUA_PATH_DEFAULT controls the default value of `$LUA_PATH`, while `LuaPathSearchPaths` controls what gets added to `$LUA_PATH` by the envHook.)
