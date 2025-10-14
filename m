From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: enable nbd engine
Date: Tue, 14 Oct 2025 00:09:38 +0000
Message-ID: <424491.rc2427591859@nixpkgs.nixlore.dev>
In-Reply-To: <424491.rc2427581549@nixpkgs.nixlore.dev>
References: <424491@nixpkgs.nixlore.dev> <424491.rc2427581549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424491#discussion_r2427591859
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
> @@ -25,16 +28,20 @@ stdenv.mkDerivation rec {
> [...]
> +  ++ lib.optional (!stdenv.hostPlatform.isDarwin) libaio
> +  ++ lib.optional withLibnbd libnbd;
>  
>    # ./configure does not support autoconf-style --build=/--host=.
>    # We use $CC instead.
>    configurePlatforms = [ ];
>  
> +  configureFlags = [ "--enable-libnbd" ];

Oops, yes, sorry.
