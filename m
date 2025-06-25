From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: build on Darwin at 3.0.3
Date: Wed, 25 Jun 2025 21:38:40 +0000
Message-ID: <420038.rc2167682710@nixpkgs.nixlore.dev>
In-Reply-To: <420038.r2959743744@nixpkgs.nixlore.dev>
References: <420038@nixpkgs.nixlore.dev> <420038.r2959743744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420038#discussion_r2167682710
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libei/package.nix b/pkgs/by-name/li/libei/package.nix
> @@ -67,6 +67,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://gitlab.freedesktop.org/libinput/libei";
>      license = licenses.mit;
>      maintainers = [ maintainers.pedrohlc ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

This shouldn't be here, because `libei` is disabled in the Input Leap package when Darwin is detected. Furthermore, `libei` does not support Darwin.
