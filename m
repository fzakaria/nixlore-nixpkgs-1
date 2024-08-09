From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: 1.11 -> 1.13
Date: Fri, 09 Aug 2024 18:26:52 +0000
Message-ID: <332051.rc1711960302@nixpkgs.nixlore.dev>
In-Reply-To: <332051.rc1711749647@nixpkgs.nixlore.dev>
References: <332051@nixpkgs.nixlore.dev> <332051.rc1711749647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332051#discussion_r1711960302
X-GitHub-Login: emilazy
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

I did this *a while* ago and so the exact motivation has slipped my memory, but IIRC I found they were unnecessary; I believe [this upstream commit](https://git.gnunet.org/libextractor.git/commit/configure.ac?id=916cc59d27c4dedbcafc51daf42beb8d1a371416) fixed the libtool search and I believe `--disable-ltdl-install` no longer worked or at least didn’t seem like it would do anything. `--enable-xpdf` was dropped in [this upstream commit](https://git.gnunet.org/libextractor.git/commit/?id=a0655d656c37edd602dc0fd40bbb53071cbfb85b) from 2009(!) with the wonderful commit message “pdf”.
