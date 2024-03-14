From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Thu, 14 Mar 2024 23:17:12 +0000
Message-ID: <286822.c1998631167@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1998631167
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> of course! i just want my favorite programming language to have a functioning nixpkgs ecosystem :)

Looking forward to someone taking over the lua maintenance (after some "running-in" ofc, I hope google-translate did a good job on "running-in") ;) As you could tell I am not an avid lua user, I just maintained the ecosystem because I needed it for neovim.

> this would actually be a regression! these need to be kept separate for the simple reason that they are often different.
> in lua 5.2 and below, only ./?.lua is checked in terms of relative paths, but for system modules, both .../?.lua and .../?/init.lua are checked.

so maybe not the default LUA_PATH but right now the lua setup hook looks at the `luaPathList` for patterns, which doesn't contain `./?.lua` so derivations with that pattern are not included in the generated LUA_PATH.

My guess (going to sleep sry ^^') is that in:
`nix-shell -p lua5_2 lua5_2.somePackageWithALuaFileAtTheRoot`
lua wont be able to require the module at /nix/store/HASH-somePackageWithALuaFileAtTheRoot/toto.lua

Feel free to ping me on matrix if you think this helps clear misunderstandings, my nickname is the same.
