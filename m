From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lilypond: modernise, enable docs
Date: Wed, 30 Apr 2025 22:40:42 +0000
Message-ID: <393173.rc2069593935@nixpkgs.nixlore.dev>
In-Reply-To: <393173.rc2069559402@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev> <393173.rc2069559402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173#discussion_r2069593935
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -69,47 +70,54 @@ stdenv.mkDerivation rec {
> [...]
>      "--with-texgyre-dir=${gyre-fonts}/share/fonts/truetype/"
>    ];
>  
>    preConfigure = ''
> -    sed -e "s@mem=mf2pt1@mem=$PWD/mf/mf2pt1@" -i scripts/build/mf2pt1.pl
> +    substituteInPlace scripts/build/mf2pt1.pl \
> +      --replace-fail "mem=mf2pt1" "mem=$PWD/mf/mf2pt1"
>      export HOME=$TMPDIR/home

It also successfully builds for me without it so maybe it can be also removed
