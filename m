From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Thu, 15 Feb 2024 22:37:34 +0000
Message-ID: <289135.c1947452170@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1947452170
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto 
> Could you add a test of what you want in pkgs/development/interpreters/lua-5/tests please ?
> 
> ```
> #!/usr/bin/env nix-shell
> #! nix-shell -i sh -p lua luaPackages.toml
> lua -e 'print(package.path)'
> echo "lua path: $LUA_PATH"
> source ./assert.sh
> # here adds some tests (lua path contains XX) and exit 1 when fails
> ```

the existing test for luajit basically already does this (it was broken before, and now it works), if i was to add more tests it would be to test the actual inclusion of modules instead of just checking the path.

i don't mind writing some more unit tests for lua, as it could clearly use them, but i would want to do that as a separate PR as the scope would be larger than just this 1 thing that is already tested for.

> NB: this will eventually need to target staging considering the number of rebuilds

do i need to do something about that?  i'm fairly new to nixpkgs.
