From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: fix strictDeps build
Date: Thu, 02 Jan 2025 14:55:51 +0000
Message-ID: <370259.rc1900959198@nixpkgs.nixlore.dev>
In-Reply-To: <370259.rc1900955088@nixpkgs.nixlore.dev>
References: <370259@nixpkgs.nixlore.dev> <370259.rc1900955088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370259#discussion_r1900959198
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -75,6 +75,9 @@ stdenv.mkDerivation rec {
>      "--with-texgyre-dir=${gyre-fonts}/share/fonts/truetype/"
>    ];
>  
> +  # to ensure FlexLexer.h is found
> +  NIX_CFLAGS_COMPILE = "-I${flex}/include";

Indeed it does.
