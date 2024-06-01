From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-qt: move to pkgs/by-name
Date: Sat, 01 Jun 2024 13:00:14 +0000
Message-ID: <316408.rc1623218483@nixpkgs.nixlore.dev>
In-Reply-To: <316408.rc1623217169@nixpkgs.nixlore.dev>
References: <316408@nixpkgs.nixlore.dev> <316408.rc1623217169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316408#discussion_r1623218483
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
> @@ -1,6 +1,6 @@
> -{ lib, mkDerivation, fetchFromGitHub, cmake, doxygen, msgpack, neovim, python3Packages, qtbase, qtsvg }:
> +{ lib, libsForQt5, fetchFromGitHub, cmake, doxygen, msgpack, neovim, python3Packages }:
>  
> -mkDerivation rec {
> +libsForQt5.mkDerivation rec {

doing so leads to 
```
Running phase: qtPreHook
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
```
