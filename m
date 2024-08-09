From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: 1.11 -> 1.13
Date: Fri, 09 Aug 2024 16:17:27 +0000
Message-ID: <332051.rc1711749647@nixpkgs.nixlore.dev>
In-Reply-To: <332051.patch.ec901a6f0a05@nixpkgs.nixlore.dev>
References: <332051@nixpkgs.nixlore.dev> <332051.patch.ec901a6f0a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332051#discussion_r1711749647
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
> @@ -58,14 +59,7 @@ stdenv.mkDerivation rec {
> [...]
> -     ++ lib.optionals videoSupport [ ffmpeg_4 libmpeg2 ];
> -
> -  configureFlags = [
> -    "--disable-ltdl-install"
> -    "--with-ltdl-include=${libtool}/include"
> -    "--with-ltdl-lib=${libtool.lib}/lib"
> -    "--enable-xpdf"
> -  ];

Can you confirm why these flags were removed? They were introduced [~15 years ago](https://github.com/NixOS/nixpkgs/commit/3c1304aef23c2dbd063af2cf55f00b0e37927982).
