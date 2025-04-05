From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:32:01 +0000
Message-ID: <391262.rc2029975039@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.4c9993c5a4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029975039
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -192,8 +192,8 @@ buildPythonPackage rec {
>        doCheck = true;
>        freetype = freetype.overrideAttrs (_: {
>          src = fetchurl {
> -          url = "https://download.savannah.gnu.org/releases/freetype/freetype-old/freetype-2.6.1.tar.gz";
> -          sha256 = "sha256-Cjx9+9ptoej84pIy6OltmHq6u79x68jHVlnkEyw2cBQ=";
> +          url = "mirror://savannah/freetype/freetype-old/freetype-2.6.1.tar.gz";

Tested with `nix-build -A python3Packages.matplotlib.tests.withOutdatedFreetype` ✅
