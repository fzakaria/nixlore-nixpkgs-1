From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Thu, 14 Mar 2024 23:03:00 +0000
Message-ID: <286822.c1998619118@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1998619118
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for not giving up with this old geezer and the good reviews ! Planning to merge tomorrow after CI passes.

of course! i just want my favorite programming language to have a functioning nixpkgs ecosystem :)

> What's next:
> 
>     1. we might want to test the default LUA_CPATH as well ?

yep, as soon as this gets merged i'm planning on writing a bunch more unit tests, namely making sure LUA_PATH gets set correctly when there are propogatedBuildInputs.

>     2. actually fix  pkgs/development/interpreters/lua-5/hooks/setup-hook.sh to not use luapathsearchpaths but the relative paths from the default LUA_PATH

this would actually be a regression!  these need to be kept separate for the simple reason that they are often different.

in lua 5.2 and below, only `./?.lua` is checked in terms of relative paths, but for system modules, both `.../?.lua` and
`.../?/init.lua` are checked.

>     3. remove luaPathList (it is used in several modules to work around the bugs we had)

deduplication is good, although we should make sure we don't break the `override` interface too much.

>     4. fix the wrapLuaProgram to actually wrap propagated lua dependencies. Should solve so many bugs.

yep, and add unit tests for that.
