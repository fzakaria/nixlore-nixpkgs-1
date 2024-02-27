From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Tue, 27 Feb 2024 20:12:13 +0000
Message-ID: <287077.rc1504913441@nixpkgs.nixlore.dev>
In-Reply-To: <287077.rc1503405773@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.rc1503405773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1504913441
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -174,21 +178,26 @@ stdenv.mkDerivation rec {
> [...]
> +    vulkan-loader
> +  ];
>  
> -  buildInputs = [
> +  buildInputs = lib.optionals (!stdenv.hostPlatform.isMinGW) [
>      at-spi2-core
> -  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
> +  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMinGW) [

fixed
