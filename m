From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: fix $PATH
Date: Sun, 14 Apr 2024 20:43:53 +0000
Message-ID: <302423.rc1564916808@nixpkgs.nixlore.dev>
In-Reply-To: <302423.rc1558032000@nixpkgs.nixlore.dev>
References: <302423@nixpkgs.nixlore.dev> <302423.rc1558032000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302423#discussion_r1564916808
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>          # Override default argv[0] setting so LilyPond can find
>          # its Scheme libraries.
>          wrapProgram "$f" --set GUILE_AUTO_COMPILE 0 \
> -                         --set PATH "${ghostscript}/bin" \
> +                         --set PATH "${ghostscript}/bin:${coreutils}/bin:$out/bin" \

You forgot `$out`, I added it
