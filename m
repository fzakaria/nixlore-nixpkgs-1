From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages.luarocks: 3.11.1-1 -> 3.12.0
Date: Sat, 07 Jun 2025 20:41:29 +0000
Message-ID: <414504.c2953002324@nixpkgs.nixlore.dev>
In-Reply-To: <414504@nixpkgs.nixlore.dev>
References: <414504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414504#issuecomment-2953002324
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'cos running `luarocks --version` would return 3.11 even after the bump:

```
➜ result/bin/luarocks --version
/nix/store/wkd671yxykwayfnwkx37q9ffginaav1w-lua5.1-luarocks-3.12.0/luarocks-3.12.0-rocks/luarocks/3.12.0-1/bin/luarocks 3.11.1
```

I believe the wrapper puts the luarocks_bootstrap (still at 3.11) in LUA_PATH and thus ends up showing the wrong version. 
One way to work around that is to bump luarocks_bootstrap too but this will trigger lots of rebuilds. Feel free to do it in your PR.
