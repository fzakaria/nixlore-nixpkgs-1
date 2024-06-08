From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neotest: enable tests
Date: Sat, 08 Jun 2024 21:14:48 +0000
Message-ID: <315735.c2156186491@nixpkgs.nixlore.dev>
In-Reply-To: <315735@nixpkgs.nixlore.dev>
References: <315735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315735#issuecomment-2156186491
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually penlight was correctly brought in but I was trying to build with lua 5.2 and the penlight check done for `require'lfs` would hide the `undefined symbol: lua_setglobal` error. To avoidthis happening again, I've overriden neotest to stick with lua 5.1.

One test seems to be flaky but it failed only once amoung several rebuilds. We can report it upstream/remove the test later or disable the checks later if that proves to be an issue.
