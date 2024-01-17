From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2022-final -> 2023.202411
Date: Wed, 17 Jan 2024 09:01:17 +0000
Message-ID: <281054.rc1455004095@nixpkgs.nixlore.dev>
In-Reply-To: <281054.rc1453417233@nixpkgs.nixlore.dev>
References: <281054@nixpkgs.nixlore.dev> <281054.rc1453417233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281054#discussion_r1455004095
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -309,46 +299,77 @@ chktex = stdenv.mkDerivation {
> [...]
>    preConfigure = "cd texk/dvisvgm";
> 
>    configureFlags = common.configureFlags
>      ++ [ "--with-system-kpathsea" ];
> 
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ core brotli ghostscript zlib freetype woff2 potrace xxHash ];
> +  buildInputs = [ core brotli ghostscript zlib freetype woff2 potrace xxHash mupdf ];

I see. Reverted to `mupdf` now.
