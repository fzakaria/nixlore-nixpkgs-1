From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] digikam: modernize, update, and use Qt 6; libsForQt5.libqtav: drop
Date: Tue, 23 Jul 2024 18:49:04 +0000
Message-ID: <329470.rc1688545326@nixpkgs.nixlore.dev>
In-Reply-To: <329470.patch.5ca94336fde2@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev> <329470.patch.5ca94336fde2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688545326
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
> @@ -1,149 +1,213 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> -  pname   = "digikam";
> -  version = "8.3.0";
> +let
> +  # Make sure the correct Darwin SDK is picked up.
> +  inherit (qt6Packages.callPackage ({ stdenv }: stdenv) { }) mkDerivation;

is this really required?
