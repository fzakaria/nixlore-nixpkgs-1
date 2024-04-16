From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxes: 1.3 -> 2.3.0
Date: Tue, 16 Apr 2024 20:13:47 +0000
Message-ID: <304512.rc1567892160@nixpkgs.nixlore.dev>
In-Reply-To: <304512.rc1567091787@nixpkgs.nixlore.dev>
References: <304512@nixpkgs.nixlore.dev> <304512.rc1567091787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304512#discussion_r1567892160
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/boxes/default.nix b/pkgs/tools/text/boxes/default.nix
> @@ -1,34 +1,38 @@
> -{ lib, stdenv, fetchFromGitHub, bison, flex }:
> +{ lib, gccStdenv, fetchFromGitHub, bison, flex, pcre2, libunistring, ncurses }:
>  
> +let stdenv = gccStdenv;

this is fairly common for fixing darwin builds

`rg "stdenv = gccStdenv;" pkgs/top-level/all-packages.nix`

some one on non darwin platforms might still want to use `stdenv`, so then they would have to know to do `boxes.override { gccStdenv = stdenv; }`

I'll leave it up to you, I am merely linking to https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
