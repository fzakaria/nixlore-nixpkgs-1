From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lua-resty-openssl can't load openssl
Date: Wed, 15 May 2024 12:49:55 +0000
Message-ID: <310052.c2112434818@nixpkgs.nixlore.dev>
In-Reply-To: <310052@nixpkgs.nixlore.dev>
References: <310052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310052#issuecomment-2112434818
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I have been looking into how to add the tests given by `lua-resty-openssl` for the past few days and I have (partially) figured it out, I am not sure how to adhere to the current conventions of the `overrides.nix` file, so I have submitted the PR as a draft. But even with the tests, none of them seem to indicate any problem with not having the actual `.so` library in their path. In trying to make a simple test as you suggested, I was unable to reproduce the environment for which that test would work. The closes I got while randomly trying some things was
```nix
      libraryImportTest = writeText "test.lua" ''
        local openssl, err = require("resty.openssl")
        print(openssl.load_library())
      '';

      checkPhase = ''
        # prove -r t
        LUA_PATH="$PWD/lib/?.lua;$LUA_PATH;;" \
          ${prev.lua.withPackages (ps: with ps; [ luaffi ])}/bin/lua ${libraryImportTest}
      '';
```
But this just results in segmentation fault...
