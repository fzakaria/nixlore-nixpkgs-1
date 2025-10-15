From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `pkgs.lua` resolve to lua 5.2.4 instead of a more modern version
Date: Wed, 15 Oct 2025 03:53:38 +0000
Message-ID: <323083.c3404417574@nixpkgs.nixlore.dev>
In-Reply-To: <323083@nixpkgs.nixlore.dev>
References: <323083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-3404417574
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another consideration is that some rocks in nixpkgs are so out of date that they won't work with recent Lua.  I recently tried to install `luaposix` for Lua 5.4 only to find that it's marked as broken.  The reason is that in nixpkgs, `luaposix` is still on version 34.1.1, released 2019-07-27; Lua 5.4 support was added in version 25.0, which was released 2020-07-06.  In other words, the version here is more than 5 years out of date and stuck at a version incompatible with Lua 5.4.

There are several broken packages: https://github.com/NixOS/nixpkgs/pull/399219#issuecomment-2809953708
Some may also be due to outdatedness.  It seems there is not a sufficient process for updating.
