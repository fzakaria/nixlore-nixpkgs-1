From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kega-fusion: migrate to by-name, enable multilib support
Date: Thu, 24 Jul 2025 00:25:42 +0000
Message-ID: <425217.rc2227009510@nixpkgs.nixlore.dev>
In-Reply-To: <425217.patch.80f4ca2c1625@nixpkgs.nixlore.dev>
References: <425217@nixpkgs.nixlore.dev> <425217.patch.80f4ca2c1625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425217#discussion_r2227009510
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kega-fusion/package.nix b/pkgs/by-name/ke/kega-fusion/package.nix
> @@ -75,15 +65,16 @@ stdenv.mkDerivation {
>      else
>        sed -i 's,^\(libmpg123path=\).*,\1${lib.getLib mpg123}/lib/libmpg123.so.0,' "$kega_localdir/Fusion.ini"
>      fi
> -
> +    # Set GDK_PIXBUF_MODULE_FILE to use 32-bit loaders
> +    export GDK_PIXBUF_MODULE_FILE="${pkgsi686Linux.gdk-pixbuf}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"

Would you please move this to a separate commit? Thanks in advance.
