From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.libva: mark unsupported
Date: Sat, 11 May 2024 13:11:23 +0000
Message-ID: <310804.rc1597446854@nixpkgs.nixlore.dev>
In-Reply-To: <310804.rc1597444952@nixpkgs.nixlore.dev>
References: <310804@nixpkgs.nixlore.dev> <310804.rc1597444952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310804#discussion_r1597446854
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
> @@ -61,5 +61,9 @@ stdenv.mkDerivation (finalAttrs: {
>        "libva-glx" "libva-wayland" "libva-x11"
>      ];
>      platforms = platforms.unix;
> +    badPlatforms = [
> +      # Mandatory libva shared library.
> +      lib.systems.inspect.platformPatterns.isStatic

Yes, that's a boolean based on the host system, so it would be suitable for `meta.broken`, but meta.platforms (and by extension badPlatforms) is supposed to be static metadata, so this is a pattern that always evaluates to the same thing, and is then checked by comparison to the current platform by the platform check.
