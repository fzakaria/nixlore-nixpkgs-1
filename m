From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emphasize luarocks "bootstrap" to avoid user confusion
Date: Wed, 12 Jun 2024 12:52:43 +0000
Message-ID: <318852.rc1636411748@nixpkgs.nixlore.dev>
In-Reply-To: <318852.patch.bf4329ac2db6@nixpkgs.nixlore.dev>
References: <318852@nixpkgs.nixlore.dev> <318852.patch.bf4329ac2db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318852#discussion_r1636411748
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      sed -e "1s@.*@#! ${lua}/bin/lua$LUA_SUFFIX@" -i "$out"/bin/*
>      substituteInPlace $out/etc/luarocks/* \
> -     --replace '${lua.luaOnBuild}' '${lua}'

@Artturin just wanted to confirm with you this was the correct choice and wont explode on crosscompilation
