From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Thu, 29 Feb 2024 06:38:46 +0000
Message-ID: <292149.rc1507081501@nixpkgs.nixlore.dev>
In-Reply-To: <292149.r1908076437@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev> <292149.r1908076437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#discussion_r1507081501
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -939,6 +938,39 @@ let
> [...]
> +        pkgs.pkg-config
> +        pkgs.cmake
> +        pkgs.curl
> +        pkgs.openssl
> +        arrow-cpp
> +        pkgs.R
> +      ] ++  lib.optionals stdenv.isDarwin [ pkgs.intltool ];
> +      buildInputs = [

Are these needed in buildinputs? If yes, are they needed in nativebuildinputs? I doubt that they need to be in both.
