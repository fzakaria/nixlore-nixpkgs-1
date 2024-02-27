From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Tue, 27 Feb 2024 20:09:11 +0000
Message-ID: <287077.rc1504908987@nixpkgs.nixlore.dev>
In-Reply-To: <287077.rc1503405081@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.rc1503405081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1504908987
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -119,14 +121,16 @@ stdenv.mkDerivation rec {
> [...]
>      pcre
> -    libproxy
>      zstd
> -    double-conversion
>      libb2
>      md4c
> +  ] ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
> +    double-conversion

fixed
