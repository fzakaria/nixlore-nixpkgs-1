From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueviewer: add missing deps
Date: Mon, 21 Apr 2025 20:45:42 +0000
Message-ID: <400202.rc2052976753@nixpkgs.nixlore.dev>
In-Reply-To: <400202.rc2051619762@nixpkgs.nixlore.dev>
References: <400202@nixpkgs.nixlore.dev> <400202.rc2051619762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400202#discussion_r2052976753
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/ueviewer/package.nix b/pkgs/by-name/ue/ueviewer/package.nix
> @@ -60,6 +62,8 @@ gccStdenv.mkDerivation (finalAttrs: {
>      [
>        libpng
>        zlib
> +      libGLU
> +      xorg.libX11

I can't test on Darwin right now either, I currently only have an aarch64-linux machine left... :sweat:

I *believe* it ran under Darwin when I packaged it though. It doesn't have a graphical mode on that platform, just a CLI mode to extract things and the likes.

`libX11` is likely only needed on Linux, so please put that into a corresponding `lib.optionals`. As for GLU... I don't *believe* it'll be needed on Darwin either, but as mentioned I can't confirm it by building it myself rn.
