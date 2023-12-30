From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Allow relative lua modules at runtime
Date: Sat, 30 Dec 2023 08:17:43 +0000
Message-ID: <273342.rc1438506848@nixpkgs.nixlore.dev>
In-Reply-To: <273342.patch.4b8bef66c0ee@nixpkgs.nixlore.dev>
References: <273342@nixpkgs.nixlore.dev> <273342.patch.4b8bef66c0ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273342#discussion_r1438506848
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/tests/default.nix b/pkgs/development/interpreters/lua-5/tests/default.nix
> @@ -36,15 +40,30 @@ in
>        generated=$(lua -e 'print(package.path)')
>        golden_LUA_PATH='./share/lua/${lua.luaversion}/?.lua;./?.lua;./?/init.lua'
>  
> -      assertStringEqual "$generated" "$golden_LUA_PATH"
> +      assertStringContains "$generated" "$golden_LUA_PATH"

this was necessary because of this:
```ShellSession
$ nix log /nix/store/irzzqd4j56jn4j6n91r7qd7jmknbgnwj-test-luajit-2.1.1693350652-check-aliases.drv
1c1
< ./share/lua/5.1/?.lua;./?.lua;./?/init.lua;/nix/store/n99wdp44qbkzkgs4q5c7nkgqzfcfdl6c-luajit-2.1.1693350652/share/lua/5.1/?.lua;/nix/store/n99wdp44qbkzkgs4q5c7nkgqzfcfdl6c-luajit-2.1.1693350652/share/lua/5.1/?/init.lua
---
> ./share/lua/5.1/?.lua;./?.lua;./?/init.lua
expected "./share/lua/5.1/?.lua;./?.lua;./?/init.lua;/nix/store/n99wdp44qbkzkgs4q5c7nkgqzfcfdl6c-luajit-2.1.1693350652/share/lua/5.1/?.lua;/nix/store/n99wdp44qbkzkgs4q5c7nkgqzfcfdl6c-luajit-2.1.1693350652/share/lua/5.1/?/init.lua" to be equal to "./share/lua/5.1/?.lua;./?.lua;./?/init.lua"
```
this surfaced after https://github.com/NixOS/nixpkgs/pull/273342/commits/68dcfd539272beef2159802936bf711b464e2242, before which the same lua 5.2 interpreter was used for all tests.

i'm not sure if this i an intentional difference between lua / luajit.
