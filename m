From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt{5,6}: update for the new Darwin SDK
Date: Fri, 11 Oct 2024 00:17:30 +0000
Message-ID: <347216.rc1796247468@nixpkgs.nixlore.dev>
In-Reply-To: <347216.patch.578b04cd1da2@nixpkgs.nixlore.dev>
References: <347216@nixpkgs.nixlore.dev> <347216.patch.578b04cd1da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347216#discussion_r1796247468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -141,15 +146,13 @@ stdenv.mkDerivation (finalAttrs: ({
> [...]
> -            -e 's|/usr/bin/xcodebuild|xcodebuild|' \
> -            -e 's|QMAKE_CONF_COMPILER=`getXQMakeConf QMAKE_CXX`|QMAKE_CXX="clang++"\nQMAKE_CONF_COMPILER="clang++"|' \
> -            ./configure
> -            substituteInPlace ./mkspecs/common/mac.conf \
> -                --replace "/System/Library/Frameworks/OpenGL.framework/" "${OpenGL}/Library/Frameworks/OpenGL.framework/" \
> -                --replace "/System/Library/Frameworks/AGL.framework/" "${AGL}/Library/Frameworks/AGL.framework/"
> +      substituteInPlace configure \
> +        --replace-fail '/usr/bin/xcode-select' '${lib.getBin xcbuild}/bin/xcode-select' \

We could also use lib.getExe'
