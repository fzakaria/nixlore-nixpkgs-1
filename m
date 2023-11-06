From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ncurses: fix splicing
Date: Mon, 06 Nov 2023 09:27:40 +0000
Message-ID: <265060.rc1382997735@nixpkgs.nixlore.dev>
In-Reply-To: <265060.rc1382722348@nixpkgs.nixlore.dev>
References: <265060@nixpkgs.nixlore.dev> <265060.rc1382722348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265060#discussion_r1382997735
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -48,20 +48,18 @@ stdenv.mkDerivation (finalAttrs: {
>          "/usr/share/terminfo" # upstream default, probably all FHS-based distros
>          "/run/current-system/sw/share/terminfo" # NixOS
>        ]}"
> -  ];
> +  ] ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "--with-build-cc=${stdenv.cc.targetPrefix}cc";

Nevermind.
