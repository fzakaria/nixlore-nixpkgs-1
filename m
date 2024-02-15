From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Thu, 15 Feb 2024 22:23:18 +0000
Message-ID: <289135.c1947436008@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1947436008
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a test of what you want in pkgs/development/interpreters/lua-5/tests please ?
```
#!/usr/bin/env nix-shell
#! nix-shell -i sh -p lua luaPackages.toml
lua -e 'print(package.path)'
echo "lua path: $LUA_PATH"
source ./assert.sh
# here adds some tests (lua path contains XX) and exit 1 when fails
```
output:
```
./share/lua/5.2/?.lua;./?.lua;./?/init.lua
```

NB: this will eventually need to target staging considering the number of rebuilds
