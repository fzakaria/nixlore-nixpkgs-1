From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Sat, 05 Oct 2024 14:57:33 +0000
Message-ID: <345965.c2395084135@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2395084135
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And here's how to quickly reproduce the broken hashes:

```shell
nix run nixpkgs#luaPackages.luarocks-nix -- nix dkjson
```

```nix
{ buildLuarocksPackage, fetchurl, luaAtLeast, luaOlder }:
buildLuarocksPackage {
  pname = "dkjson";
  version = "2.8-1";
  knownRockspec = (fetchurl {
    url    = "mirror://luarocks/dkjson-2.8-1.rockspec";
    sha256 = "060410qpbsvmw2kwbkwh5ivcpnqqcbmcj4dxhf8hvjgvwljsrdka";
  }).outPath;
  src = fetchurl {
    url    = "http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz";
    sha256 = "0js9z5ja3ws1i9gj2m673459rwm0gadxbf86mcif7d8286h61yh9";
  };

  disabled = luaOlder "5.1" || luaAtLeast "5.5";

  meta = {
    homepage = "http://dkolf.de/dkjson-lua/";
    description = "David Kolf's JSON module for Lua";
    license.fullName = "MIT/X11";
  }
```
