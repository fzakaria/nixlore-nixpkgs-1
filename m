From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: fix $PATH
Date: Thu, 18 Apr 2024 09:14:29 +0000
Message-ID: <302423.rc1570334682@nixpkgs.nixlore.dev>
In-Reply-To: <302423.rc1570256022@nixpkgs.nixlore.dev>
References: <302423@nixpkgs.nixlore.dev> <302423.rc1570256022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302423#discussion_r1570334682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -19,9 +19,10 @@ stdenv.mkDerivation rec {
> [...]
>          # Override default argv[0] setting so LilyPond can find
>          # its Scheme libraries.
> -        wrapProgram "$f" --set GUILE_AUTO_COMPILE 0 \
> -                         --set PATH "${ghostscript}/bin" \
> -                         --argv0 "$f"
> +        wrapProgram "$f" \
> +          --set GUILE_AUTO_COMPILE 0 \
> +          --set PATH "${lib.makeBinPath [ ghostscript coreutils "$out" ]}" \

> Dealing with bash variables in Nix functions is dangerous.

We are doing this all over the place.
