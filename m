From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.libva: mark unsupported
Date: Sat, 11 May 2024 12:57:17 +0000
Message-ID: <310804.rc1597444952@nixpkgs.nixlore.dev>
In-Reply-To: <310804.patch.a29eb36b42a6@nixpkgs.nixlore.dev>
References: <310804@nixpkgs.nixlore.dev> <310804.patch.a29eb36b42a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310804#discussion_r1597444952
X-GitHub-Login: SuperSandro2000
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

Is there a difference to stdenv.isStatic?
