From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 28 Apr 2025 12:01:19 +0000
Message-ID: <401565.c2835016454@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2835016454
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Function calls:

> There are other features that I don't think nixpkgs needs to support:

While we could come up with some structured way to represent a function or function call with an attrset structure, I believe most formats in `lib.generators` and `pkgs.formats` prefer to offer a more general escape hatch: "raw strings"

E.g. lua has `lib.generators.mkLuaInline` (aka `(pkgs.formats.lua {}).lib.mkRaw`).

The serialisation function checks for `_type == "lua-inline"`, then serialises as `"(${v.expr})"`.
