From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ncurses: fix splicing
Date: Thu, 02 Nov 2023 21:19:23 +0000
Message-ID: <265060.rc1380791918@nixpkgs.nixlore.dev>
In-Reply-To: <265060.rc1380780012@nixpkgs.nixlore.dev>
References: <265060@nixpkgs.nixlore.dev> <265060.rc1380780012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265060#discussion_r1380791918
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -48,20 +48,17 @@ stdenv.mkDerivation (finalAttrs: {
>          "/usr/share/terminfo" # upstream default, probably all FHS-based distros
>          "/run/current-system/sw/share/terminfo" # NixOS
>        ]}"
> -  ];
> +  ] ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "--with-build-cc=${stdenv.cc.targetPrefix}cc";

Could maybe use a comment then.
