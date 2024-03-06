From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 22:39:59 +0000
Message-ID: <286822.c1981978344@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1981978344
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why are we even patching LUA_PATH_DEFAULT via luaconf.h? to remove the /usr/... prefixes?

Yes and also to have `;;` work correctly. Wrapping the interpreter wouldn't work for `;;`. I've added a mention in the manual.

> luajit explicitly says that patching luaconf.h shouldn't be needed, yet we do it anyways.

I've added LUA_ROOT to makeFlags after finding in the luajit source code  an `#ifdef LUA_ROOT` (contrary to puc lua that just defines it). It works ok but I wondered if it is even necessary, maybe it's just the default behavior.

While fixing luajit and updating the golden test, I also noticed that the LUA_PATH contains `share/lua/luajit-2.1/?.lua` which doesn't work well with the setup hook. I've quickly introduced LUA_PATH_PATTERN and redirected lua.pkgs.luaLib.LuaPathList to interpreter-specific versions to account for it but I am open to suggestions. For instance we could ditch de the LUA_PATH_PATTERN thing for now and just check for lua files in a derivation to add it to the LUA_PATH.
