From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Sat, 17 Feb 2024 19:04:23 +0000
Message-ID: <289135.c1950285053@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1950285053
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it fixes `nix-build -A luajit.tests` so that's cool but `nix-shell -p lua luaPackages.argparse` still ignores local files
>
> ```
> $ nix-shell -p lua luaPackages.argparse
> $ echo $LUA_PATH
> /nix/store/p8rnf25wx45kggkm7c2dcxk6svsn0hbh-lua5.2-argparse-0.7.1-1/share/lua/5.2/?.lua;/nix/store/p8rnf25wx45kggkm7c2dcxk6svsn0hbh-lua5.2-argparse-0.7.1-1/share/lua/5.2/?/init.lua
> ```
@teto `nix-shell -p` always uses the system <nixpkgs> channel.

run `NIX_PATH=nixpkgs=$PWD/default.nix nix-shell -p luaPackages.argparse lua` to use the local branch of nixpkgs.
