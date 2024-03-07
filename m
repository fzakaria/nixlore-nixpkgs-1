From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Thu, 07 Mar 2024 14:30:01 +0000
Message-ID: <292149.rc1516249392@nixpkgs.nixlore.dev>
In-Reply-To: <292149.rc1516246079@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev> <292149.rc1516246079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#discussion_r1516249392
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -939,6 +938,28 @@ let
> [...]
> +      postPatch = ''
> +        patchShebangs configure
> +      '';
> +      nativeBuildInputs = [
> +        pkgs.pkg-config
> +        pkgs.cmake
> +        arrow-cpp
> +      ] ++ lib.optionals stdenv.isDarwin [ pkgs.intltool ];

PS: it's important to do `attrs.buildInputs ++` when you overrideAttrs, because otherwise you erase any existing buildinput that the package may have (possibly only in the future).
