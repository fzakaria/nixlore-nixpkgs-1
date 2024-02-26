From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Mon, 26 Feb 2024 22:29:01 +0000
Message-ID: <287077.rc1503393938@nixpkgs.nixlore.dev>
In-Reply-To: <287077.rc1495088336@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.rc1495088336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1503393938
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -42,7 +42,7 @@ let
>        qtModule = callPackage ./qtModule.nix { };
>  
>        qtbase = callPackage ./modules/qtbase.nix {
> -        withGtk3 = true;
> +        withGtk3 = !stdenv.hostPlatform.isMinGW;

No change since gtk3 appears to indicate it has mingw support when in fact it doesn't.
