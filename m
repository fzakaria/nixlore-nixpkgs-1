From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Thu, 14 Mar 2024 22:51:02 +0000
Message-ID: <286822.c1998608528@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1998608528
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for not giving up with this old geezer and the good reviews ! Planning to merge tomorrow after CI passes.

What's next:
1. we might want to test the default LUA_CPATH as well ? 
2. actually fix  pkgs/development/interpreters/lua-5/hooks/setup-hook.sh to not use luapathsearchpaths but the relative paths from the default LUA_PATH
3. remove luaPathList (it is used in several modules to work around the bugs we had)
4. fix the wrapLuaProgram to actually wrap propagated lua dependencies. Should solve so many bugs.
