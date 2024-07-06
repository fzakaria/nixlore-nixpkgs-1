From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j4-dmenu-desktop: unstable-2023-09-12 -> r3.2
Date: Sat, 06 Jul 2024 19:18:23 +0000
Message-ID: <319066.rc1667414891@nixpkgs.nixlore.dev>
In-Reply-To: <319066.rc1634991819@nixpkgs.nixlore.dev>
References: <319066@nixpkgs.nixlore.dev> <319066.rc1634991819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319066#discussion_r1667414891
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/j4-dmenu-desktop/default.nix b/pkgs/applications/misc/j4-dmenu-desktop/default.nix
> @@ -1,14 +1,14 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, dmenu }:
> +{ lib, stdenv, fetchFromGitHub, cmake, dmenu, fmt, spdlog }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation rec {

`finalAttrs` generally has better properties, like consistent version overrides (see https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1979152319 for an example).
