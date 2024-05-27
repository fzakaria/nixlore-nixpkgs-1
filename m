From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-jwt: unbreak build
Date: Mon, 27 May 2024 09:33:11 +0000
Message-ID: <314863.c2133070351@nixpkgs.nixlore.dev>
In-Reply-To: <314863@nixpkgs.nixlore.dev>
References: <314863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314863#issuecomment-2133070351
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how lua packaging works.

I tried adding
```
lua-resty-hmac-ffi,,,,,,
```
to `luarocks-packages.csv` but the update script said it can't find a rockspec file.

I then tried
```
lua-resty-hmac-ffi,https://raw.githubusercontent.com/jkeys089/lua-resty-hmac/master/rockspec/lua-resty-hmac-ffi-0.06-1.rockspec,,,,,
```
which made the update script succeed and added

```nix
lua-resty-hmac-ffi = callPackage({ buildLuarocksPackage, fetchFromGitHub, lua }:
buildLuarocksPackage {
  pname = "lua-resty-hmac-ffi";
  version = "0.06-1";

  src = fetchFromGitHub {
    owner = "jkeys089";
    repo = "lua-resty-hmac";
    rev = "0.06-1";
    hash = "sha256-CdYps8gqJqa0UzvZ8CsesEyBIb3rr0ZD+ugCr5P96NM=";
  };

  disabled = lua.luaversion != "5.1";

  meta = {
    homepage = "https://github.com/jkeys089/lua-resty-hmac";
    description = "HMAC functions for ngx_lua and LuaJIT";
    license.fullName = "BSD-2-Clause License";
  };
}) {};
```
to `generated-packages.nix`.

The generated package fails to build with

```
nix-build . -A lua51Packages.lua-resty-hmac-ffi  
this derivation will be built:
  /nix/store/x9nxshr63vic92az9ipdsp64j8fjib48-lua5.1-lua-resty-hmac-ffi-0.06-1.drv
building '/nix/store/x9nxshr63vic92az9ipdsp64j8fjib48-lua5.1-lua-resty-hmac-ffi-0.06-1.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/qj87v712lzw6kwzd47cj36lb55yp5rq1-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: installPhase

Error: File not found: ./lua-resty-hmac-ffi-0.06-1.rockspec
```

Which seems like a strange error. I'm probably doing something wrong.
