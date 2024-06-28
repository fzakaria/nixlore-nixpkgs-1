From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why does `pkgs.lua` resolve to lua 5.2.4 instead of a more modern version
Date: Fri, 28 Jun 2024 03:57:03 +0000
Message-ID: <323083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323083
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is inspired by https://github.com/NixOS/nixpkgs/issues/323016.

I found it quite interesting that `pkgs.lua` resolves to lua 5.2.4, and especially given that this released way back in 2011, is probably due an update. Lua 5.4.x, by contrast, has been released since 2020, with the most recent version being 5.4.7.

I know normally we hold off pushing a major bump (see python3 being on 3.11 when 3.13 is out), but Lua has been out for many years. Seems like it's about time for a rev bump.

If it's legacy compat we are concerned with, then have them changed to `pkgs.lua_5_2` (i wouldn't even mind making this pr). I think bumping the generic alias to a higher default is better for most people, new Nix/OS users, and even older users looking to adopt newer Lua packages.

Honestly I have a similar (albiet I guess less important) issue with `pkgs.python` resolving to python2 and `pkgs.python3` being the necessary output instead of the other way around `pkgs.python ==> python3` and `pkgs.python2 ==> python2`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323083
