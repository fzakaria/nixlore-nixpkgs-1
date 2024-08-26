From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emphasize luarocks "bootstrap" to avoid user confusion
Date: Mon, 26 Aug 2024 22:35:38 +0000
Message-ID: <318852.rc1731900475@nixpkgs.nixlore.dev>
In-Reply-To: <318852.rc1636411748@nixpkgs.nixlore.dev>
References: <318852@nixpkgs.nixlore.dev> <318852.rc1636411748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318852#discussion_r1731900475
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      sed -e "1s@.*@#! ${lua}/bin/lua$LUA_SUFFIX@" -i "$out"/bin/*
>      substituteInPlace $out/etc/luarocks/* \
> -     --replace '${lua.luaOnBuild}' '${lua}'

This seems to have caused a regression:

```bash
nix build nixpkgs#luajit_openresty.pkgs.luarocks_bootstrap
```
> substituteStream() in derivation luarocks_bootstrap-3.11.1: ERROR: pattern /nix/store/4qkdd4slrr3i8rsk0zj4kk0rmyqmbli4-luajit-2.1-20220915 doesn't match anything in file '/nix/store/g3w19f2xclqqh6yn9rf1vcnxi5icbjgx-luarocks_bootstrap-3.11.1/etc/luarocks/config-5.1.lua'
> error: builder for '/nix/store/v700wnxlzmvxsxizc86bc4q1bljcyisk-luarocks_bootstrap-3.11.1.drv' failed with exit code 1
