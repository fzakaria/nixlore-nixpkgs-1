From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: fix hashes
Date: Thu, 15 Aug 2024 14:38:25 +0000
Message-ID: <333779.c2291411956@nixpkgs.nixlore.dev>
In-Reply-To: <333779@nixpkgs.nixlore.dev>
References: <333779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333779#issuecomment-2291411956
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the old rockspec file at `/nix/store/hwjc89zpwhn6bbxhf20bmf0722nlnmzn-dkjson-2.8-1.rockspec` in my local store. The hash is the old one from this PR and the contents are
~~~lua
package = "dkjson"
version = "2.8-1"
source = {
  url = "http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz",
  file = "dkjson-2.8.tar.gz"
}
description = {
  summary = "David Kolf's JSON module for Lua",
  detailed = [[
dkjson is a module for encoding and decoding JSON data. It supports UTF-8.

JSON (JavaScript Object Notation) is a format for serializing data based
on the syntax for JavaScript data structures.

dkjson is written in Lua without any dependencies, but
when LPeg is available dkjson can use it to speed up decoding.
]],
  homepage = "http://dkolf.de/dkjson-lua/",
  license = "MIT/X11"
}
dependencies = {
  "lua >= 5.1, < 5.5"
}
build = {
  type = "builtin",
  modules = {
    dkjson = "dkjson.lua"
  }
}

~~~
(there is an empty line at the end not sure if github shows that correctly, for me the `nix hash file --base32` is `060410qpbsvmw2kwbkwh5ivcpnqqcbmcj4dxhf8hvjgvwljsrdka`)

I do not know how to resolve the mirror://luarocks/ url so I can not fetch the new version and do a diff right now.

UPDATE:
The rockspec did not change the two hashes in the diff are just the two different hash formats for the same content:
~~~sh
nix hash file /nix/store/hwjc89zpwhn6bbxhf20bmf0722nlnmzn-dkjson-2.8-1.rockspec
nix hash file --base32 /nix/store/hwjc89zpwhn6bbxhf20bmf0722nlnmzn-dkjson-2.8-1.rockspec
~~~
