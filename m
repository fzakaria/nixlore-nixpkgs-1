From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix darwin builds by adding libutil dependency
Date: Sat, 02 Nov 2024 02:08:34 +0000
Message-ID: <352912.rc1826444781@nixpkgs.nixlore.dev>
In-Reply-To: <352912.patch.dd1a1cc582e9@nixpkgs.nixlore.dev>
References: <352912@nixpkgs.nixlore.dev> <352912.patch.dd1a1cc582e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352912#discussion_r1826444781
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mg/default.nix b/pkgs/applications/editors/mg/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>    '';
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ ncurses ];
> +  buildInputs = [ ncurses ] ++ lib.optional stdenv.isDarwin [ darwin.libutilHeaders ];

What's the difference between `libutilHeaders` and `libutil`? For me, this builds with just `libutil` and switching between the two doesn't seem to rebuild.
