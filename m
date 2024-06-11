From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j4-dmenu-desktop: unstable-2023-09-12 -> r3.2
Date: Tue, 11 Jun 2024 14:39:56 +0000
Message-ID: <319066.rc1635012435@nixpkgs.nixlore.dev>
In-Reply-To: <319066.rc1634991819@nixpkgs.nixlore.dev>
References: <319066@nixpkgs.nixlore.dev> <319066.rc1634991819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319066#discussion_r1635012435
X-GitHub-Login: benjamb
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

It just felt cleaner. AFAICT the only reason `finalAttrs` was brought in historically was since a non-release revision was selected, but I've switched back to tracking tagged versions.
