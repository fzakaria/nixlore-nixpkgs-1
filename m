From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret: set cflags
Date: Fri, 25 Apr 2025 19:24:11 +0000
Message-ID: <389287.rc2060776217@nixpkgs.nixlore.dev>
In-Reply-To: <389287.patch.b58ef718f995@nixpkgs.nixlore.dev>
References: <389287@nixpkgs.nixlore.dev> <389287.patch.b58ef718f995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389287#discussion_r2060776217
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
> @@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
>      gawk
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-DZAPRET_GH_VER=${finalAttrs.src.tag} -DZAPRET_GH_HASH=0000000";

This project supports settings cflags via Makefile variable, you can do it like this:
```nix
  preBuild = ''
    makeFlagsArray+=("CFLAGS=-DZAPRET_GH_VER=${finalAttrs.src.tag} -DZAPRET_GH_HASH=0000000")
  '';
```
