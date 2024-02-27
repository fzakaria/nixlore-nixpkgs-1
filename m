From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Tue, 27 Feb 2024 20:11:48 +0000
Message-ID: <287077.rc1504912872@nixpkgs.nixlore.dev>
In-Reply-To: <287077.rc1503407423@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.rc1503407423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1504912872
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -174,21 +178,26 @@ stdenv.mkDerivation rec {
> [...]
> +    libGL
> +  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
> +    vulkan-headers
> +    vulkan-loader
> +  ];
>  
> -  buildInputs = [
> +  buildInputs = lib.optionals (!stdenv.hostPlatform.isMinGW) [

fixed
