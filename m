From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: `"${pkg}/bin/${pkg.meta.mainProgram}"` -> `"${lib.getExe pkg}"`
Date: Sun, 01 Nov 2026 16:18:22 +0000
Message-ID: <318290.rc4436401304@nixpkgs.nixlore.dev>
In-Reply-To: <318290.rc1640286795@nixpkgs.nixlore.dev>
References: <318290@nixpkgs.nixlore.dev> <318290.rc1640286795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318290#discussion_r4436401304
X-GitHub-Login: pbsds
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

the second instance does not match the regex, which requires `"`
