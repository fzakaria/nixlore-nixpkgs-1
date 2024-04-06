From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 13:04:45 +0000
Message-ID: <302040.rc1554584026@nixpkgs.nixlore.dev>
In-Reply-To: <302040.rc1554583783@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev> <302040.rc1554583783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040#discussion_r1554584026
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cp *.ttf $FONT_PATH
> +    cp *.TTF $FONT_PATH
> +
> +    echo "Fixing Permissions..."
> +    chmod 644 $FONT_PATH/*
> +
> +    echo "Installation Finished."
> +  '';

Please also add runHooks, as in https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#phases-sec-stdenv-phases
