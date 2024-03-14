From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Thu, 14 Mar 2024 23:25:13 +0000
Message-ID: <286822.c1998638061@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1998638061
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking forward to someone taking over the lua maintenance (after some "running-in" ofc, I hope google-translate did a good job on "running-in") ;) As you could tell I am not an avid lua user, I just maintained the ecosystem because I needed it for neovim.

i probably will set myself as a lua maintainer after this PR gets merged, although getting access to the community builder would let me actually perform real tests on the lua ecosystem.

> My guess (going to sleep sry ^^') is that in:
nix-shell -p lua5_2 lua5_2.somePackageWithALuaFileAtTheRoot
lua wont be able to require the module at /nix/store/HASH-somePackageWithALuaFileAtTheRoot/toto.lua

as far as i know this is intended behavior.  derivations (other than source derivations) generally should not put their files in the derivation root.  if there are any derivations that do this, those derivations should be changed.
