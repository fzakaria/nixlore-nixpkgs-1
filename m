From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetex: remove override libpng
Date: Sat, 30 Dec 2023 21:55:10 +0000
Message-ID: <270107.rc1438726619@nixpkgs.nixlore.dev>
In-Reply-To: <270107.patch.16c1bdef1621@nixpkgs.nixlore.dev>
References: <270107@nixpkgs.nixlore.dev> <270107.patch.16c1bdef1621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270107#discussion_r1438726619
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/tetex/default.nix b/pkgs/tools/typesetting/tex/tetex/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, flex, bison, zlib, libpng, ncurses, ed, automake }:
> +{ lib, stdenv, fetchurl, flex, bison, zlib, libpng12, libpng ? libpng12, ncurses, ed, automake }:

```
error: builder for '/nix/store/hapr60a6qhjwd2hhf5ljz2334pmfp5ll-tetex-3.0.drv' failed with exit code 2;
       last 10 log lines:
       > writepng.c:152:45: error: invalid use of incomplete typedef 'png_info' {aka 'struct png_info_def'}
       >   152 |             pdfbuf[pdfptr++] = png_info(img)->palette[i].blue;
       >       |                                             ^~
```

The issue is explained here https://github.com/NixOS/nixpkgs/issues/259879#issuecomment-1827743352
