From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Mon, 26 Feb 2024 22:43:15 +0000
Message-ID: <287077.rc1503405081@nixpkgs.nixlore.dev>
In-Reply-To: <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1503405081
X-GitHub-Login: NickCao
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

`double-conversion` is now supported on windows since https://github.com/NixOS/nixpkgs/pull/290089
