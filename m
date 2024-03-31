From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sun, 31 Mar 2024 17:11:52 +0000
Message-ID: <286822.c2028828086@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-2028828086
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat so I had a look at both builds. In knot-resolver logs, we see in the logs that LUA_PATH contains paths towards libraries but http. As the derivation was a bit convoluted, I chose to look at libpeas which looked simpler. There doesn't seem to be an issue with the lua hooks.
```
$ nix develop ~/nixpkgs#libpeas2
$ genericBuild
...
meson.build:404:2: ERROR: Problem encountered: Lua51 requested but failed to locate suitable Lua51 and LGI support
$ echo $LUA_PATH  
`;;;/nix/store/yn9ncrx9fhp9zqpqisqcq601v2wlgp5w-lua5.1-lgi-0.9.2-1/share/lua/5.1/?.lua;/nix/store/yn9ncrx9fhp9zqpqisqcq601v2wlgp5w-lua5.1-lgi-0.9.2-1/share/lua/5.1/?/init.lua` 
$ cd ../  # go to build/ 's parent directory
$ mesonConfigurePhase # try again with same outcoe
```
so the path looked correct (folders exist) ?
I am not familiar with meson at all. Is it possible that meson's check is faulty ? or at least doesn't cover our usecase ? In the knot's resolver logs we can see `/usr/local` paths which should not appear so I wonder if there isn't any any magic somewhere in meson or build scripts of those 2 packages.
