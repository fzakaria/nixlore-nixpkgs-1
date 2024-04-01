From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Mon, 01 Apr 2024 22:44:48 +0000
Message-ID: <286822.c2030703864@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-2030703864
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the easy repro

seemed like I used bash `globstar` wrong (I had tested but not correctly apparently, http is a good test because there is no lua file directly in share/lua/5.1/ but only in its http subfolder), aka a `**.lua` pattern doesn't work, it has to be `**/*.lua`

If you adapt the for loop in pkgs/development/interpreters/lua-5/hooks/setup-hook.sh with
```
-  for _file in ${absPattern/\?/\*\*}; do
+ for _file in ${absPattern/\?/\*\*\/\*}; do
```
it works. Gonna send a patch tomorrow, so dont revert if you can ;)
