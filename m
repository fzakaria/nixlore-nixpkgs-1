From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Mon, 16 Dec 2024 23:55:35 +0000
Message-ID: <364975.rc1887721607@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1887721607
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii-weather/package.nix b/pkgs/by-name/as/ascii-weather/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  ncurses,
> +  gccStdenv,
> +}:
> +gccStdenv.mkDerivation {

After looking at the codebase, there's really nothing GCC-specific that prevents it from working with Clang, aside from the Makefile forcing it to be used (`CC = gcc`).

Can you change the Makefile so that it respects the CC set by the build system? We really would like to avoid requiring GCC on Darwin if possible.
