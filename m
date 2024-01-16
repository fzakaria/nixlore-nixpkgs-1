From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2022-final -> 2023.202411
Date: Tue, 16 Jan 2024 13:19:17 +0000
Message-ID: <281054.rc1453417233@nixpkgs.nixlore.dev>
In-Reply-To: <281054.patch.47b2c8fe97cc@nixpkgs.nixlore.dev>
References: <281054@nixpkgs.nixlore.dev> <281054.patch.47b2c8fe97cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281054#discussion_r1453417233
X-GitHub-Login: veprbl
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

```suggestion
  buildInputs = [ core brotli ghostscript zlib freetype woff2 potrace xxHash mupdf-headless ];
```
#280285
