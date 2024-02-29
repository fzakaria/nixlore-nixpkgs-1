From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Thu, 29 Feb 2024 06:39:50 +0000
Message-ID: <292149.rc1507082553@nixpkgs.nixlore.dev>
In-Reply-To: <292149.r1908076437@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev> <292149.r1908076437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#discussion_r1507082553
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -939,6 +938,39 @@ let
> [...]
> +      # R is needed at compile time; otherwise: "> /nix/store/zf8hff9bnlfix7l7gjsnv3jc22lxzzxx-stdenv-darwin/setup: line 1593: R: command not found"
> +      nativeBuildInputs = [
> +        pkgs.pkg-config
> +        pkgs.cmake
> +        pkgs.curl
> +        pkgs.openssl
> +        arrow-cpp
> +        pkgs.R

This was darwin-only dependency, correct?
