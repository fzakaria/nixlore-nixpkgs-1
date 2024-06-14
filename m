From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: `"${pkg}/bin/${pkg.meta.mainProgram}"` -> `"${lib.getExe pkg}"`
Date: Fri, 14 Jun 2024 19:58:50 +0000
Message-ID: <318290.rc1640286795@nixpkgs.nixlore.dev>
In-Reply-To: <318290.r2119167117@nixpkgs.nixlore.dev>
References: <318290@nixpkgs.nixlore.dev> <318290.r2119167117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318290#discussion_r1640286795
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfizz/default.nix b/pkgs/applications/audio/sfizz/default.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
>      cp ${catch2}/include/catch2/catch.hpp tests/catch2/catch.hpp
>  
>      substituteInPlace plugins/editor/external/vstgui4/vstgui/lib/platform/linux/x11fileselector.cpp \
> -      --replace 'zenitypath = "zenity"' 'zenitypath = "${gnome.zenity}/bin/zenity"'
> +      --replace 'zenitypath = "zenity"' 'zenitypath = "${lib.getExe gnome.zenity}"'
>      substituteInPlace plugins/editor/src/editor/NativeHelpers.cpp \
>        --replace '/usr/bin/zenity' '${gnome.zenity}/bin/zenity'

Looks like your script only got the first instance in each file.
