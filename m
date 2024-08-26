From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emphasize luarocks "bootstrap" to avoid user confusion
Date: Mon, 26 Aug 2024 23:00:42 +0000
Message-ID: <318852.rc1731918749@nixpkgs.nixlore.dev>
In-Reply-To: <318852.rc1636411748@nixpkgs.nixlore.dev>
References: <318852@nixpkgs.nixlore.dev> <318852.rc1636411748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318852#discussion_r1731918749
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      sed -e "1s@.*@#! ${lua}/bin/lua$LUA_SUFFIX@" -i "$out"/bin/*
>      substituteInPlace $out/etc/luarocks/* \
> -     --replace '${lua.luaOnBuild}' '${lua}'

Hmm that file is empty, I was wondering why it was added and found that it was added by me :D https://github.com/NixOS/nixpkgs/commit/7b24b57c14b954ff15a0b49b8a0404a222e3f258

`pkgsCross.aarch64-multiplatform.luaPackages.luarocks_bootstrap` contains 

```
-- LuaRocks configuration

rocks_trees = {
   { name = "user", root = home .. "/.luarocks" };
   { name = "system", root = "/nix/store/zsqak897x5y75i3jh9brih1pd3silpih-luarocks_bootstrap-aarch64-unknown-linux-gnu-3.11.1" };
}
variables = {
   LUA_DIR = "/nix/store/29p4fvkmbr6hy91304dcsragir7k7bmm-lua-aarch64-unknown-linux-gnu-5.2.4";
   LUA_BINDIR = "/nix/store/29p4fvkmbr6hy91304dcsragir7k7bmm-lua-aarch64-unknown-linux-gnu-5.2.4/bin";
   LUA_VERSION = "5.2";
   LUA = "/nix/store/29p4fvkmbr6hy91304dcsragir7k7bmm-lua-aarch64-unknown-linux-gnu-5.2.4/bin/lua";
}
```
