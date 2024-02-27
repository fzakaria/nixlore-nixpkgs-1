From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Tue, 27 Feb 2024 20:08:02 +0000
Message-ID: <287077.rc1504907262@nixpkgs.nixlore.dev>
In-Reply-To: <287077.rc1495088336@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.rc1495088336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1504907262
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

My hope is that we can leave the mingw conditional for now to get initial mingw support for qtbase. When gtk3 actually has mingw support, we can change that line. I suspect that adding mingw support for gtk3 may not be trivial.
