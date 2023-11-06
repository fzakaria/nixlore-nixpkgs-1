From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ncurses: fix splicing
Date: Mon, 06 Nov 2023 18:10:11 +0000
Message-ID: <265060.rc1383761509@nixpkgs.nixlore.dev>
In-Reply-To: <265060.rc1383099942@nixpkgs.nixlore.dev>
References: <265060@nixpkgs.nixlore.dev> <265060.rc1383099942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265060#discussion_r1383761509
X-GitHub-Login: kjeremy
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

Ah, it succeeded for me previously because I had `boot.binfmt.emulatedSyatems = [ "armv7l-linux" "aarch64-linux" ];` in my `configuration.nix`. It failed once I removed that.
