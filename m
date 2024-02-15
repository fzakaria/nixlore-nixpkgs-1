From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Thu, 15 Feb 2024 09:18:01 +0000
Message-ID: <287077.rc1490684033@nixpkgs.nixlore.dev>
In-Reply-To: <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1490684033
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -42,7 +42,7 @@ let
>        qtModule = callPackage ./qtModule.nix { };
>  
>        qtbase = callPackage ./modules/qtbase.nix {
> -        withGtk3 = true;
> +        withGtk3 = (!stdenv.hostPlatform.isMinGW);

Unneeded parenthesis.
