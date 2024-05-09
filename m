From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lua-resty-openssl can't load openssl
Date: Thu, 09 May 2024 15:54:39 +0000
Message-ID: <310052.c2102942825@nixpkgs.nixlore.dev>
In-Reply-To: <310052@nixpkgs.nixlore.dev>
References: <310052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310052#issuecomment-2102942825
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would you like to become a maintainer ? 
openresty is going to be even more broken after the next staging-next merge because of a change I made (basically it relies on submodules but I disabled it for practical reasons). 

You dont describe how you get your lua environment. 
Durign the build, we rely on luarocks to install dependencies, you can check with  drv.luarocksConfig.
Maybe a path here needs to be hardcoded, anyhow adding a test like you did:
```
> a, err = require("resty.openssl")
> print(a.load_library())
```
would be nice (or run upstream's tests if there are any)
