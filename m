From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 07 Nov 2024 14:15:30 +0000
Message-ID: <354137.rc1832754937@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1832137446@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1832137446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1832754937
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -99,6 +99,8 @@ stdenv.mkDerivation (finalAttrs: {
>      CFLAGS=-D_XOPEN_SOURCE_EXTENDED
>    '';
>  
> +  hardeningDisable = lib.optionals stdenv.hostPlatform.isCygwin [ "fortify" ];

@alyssais I wanted to, but I'm not sure where the best place to do that would be. Should it be an additional condition in the default value of `defaultHardeningFlags` in `pkgs/build-support/bintools-wrapper`?
