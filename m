From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lua-resty-openssl can't load openssl
Date: Thu, 09 May 2024 18:25:04 +0000
Message-ID: <310052.c2103195457@nixpkgs.nixlore.dev>
In-Reply-To: <310052@nixpkgs.nixlore.dev>
References: <310052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310052#issuecomment-2103195457
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would you like to become a maintainer ?

If I manage to build it now, and also on staging-next, I would maintain it. Though I will have to look at the source code for the nix helpers a little more, for example, currently `lua-resty-core` seems broken, but my fix was to add this to the config:
`makeFlags = [ "LUA_LIB_DIR=$(out)/share/lua/$(LUA_VERSION)" ];`

I don't know if its right, but it did fix the problem, since the Lua files weren't going into `/share/lua/5.1/` which seems to be where they are supposed to go, while `/lib` and `/lib/lua` are for system/.so libraries.

> relies on submodules but I disabled it for practical reasons

Could you link to a PR with the changes you are talking about? I am not quite sure what you mean.

> You dont describe how you get your lua environment.

It was just a simple withPackages. Can be mostly repeated with:
```
$ nix-shell -p "lua.withPackages (ps: with ps; [ lua-resty-openssl luaffi ])"
$ LD_LIBRARY_PATH=$(nix-build '<nixpkgs>' -A openssl.out --no-link)/lib lua -e "print(require('resty.openssl').load_library())"
```
It segfaults because `-e`, but that is expected, it just doesn't print `false` which is what would happen without the LD var.

Anyway, I had a look at the source before, and it seems it is using the `ffi.load()` way to loading libraries. I just couldn't figure out what path `ffi.load()` searches in. I will look more into `drv.luarocksConfig`.
