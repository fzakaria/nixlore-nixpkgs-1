From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Sun, 02 Mar 2025 19:38:54 +0000
Message-ID: <379534.rc1976699934@nixpkgs.nixlore.dev>
In-Reply-To: <379534.rc1976698448@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev> <379534.rc1976698448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#discussion_r1976699934
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
> @@ -1,17 +1,48 @@
> [...]
> -      ++ lib.optionals (os == "linux" && stdenv.isx86_64) (with pkgsi686Linux; [ glibc xorg.libX11 xorg.libXrender xorg.libXext fontconfig.lib freetype zlib ])
> -    );
> +    (with pkgs; [
> +      glibc
> +      freetype
> +      fontconfig
> +      fontconfig.lib
> +      stdenv.cc.cc.libgcc or null # fix for https://github.com/NixOS/nixpkgs/issues/226357

The `tools` is an old package that is obsoleted from the Google side, so we probably have to remove it in near future. I would not touch it, especially that this change is only related to formatting.
