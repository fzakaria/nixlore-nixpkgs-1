From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emphasize luarocks "bootstrap" to avoid user confusion
Date: Mon, 26 Aug 2024 23:12:14 +0000
Message-ID: <318852.rc1731925946@nixpkgs.nixlore.dev>
In-Reply-To: <318852.rc1636411748@nixpkgs.nixlore.dev>
References: <318852@nixpkgs.nixlore.dev> <318852.rc1636411748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318852#discussion_r1731925946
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

I don't know what the conditions are to have that file populated so maybe it should be `replace-warn`?
