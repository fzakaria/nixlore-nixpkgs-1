From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.morecantile: 5.3.0 -> 5.4.2
Date: Mon, 23 Sep 2024 09:29:39 +0000
Message-ID: <343354.rc1771054361@nixpkgs.nixlore.dev>
In-Reply-To: <343354.rc1770583102@nixpkgs.nixlore.dev>
References: <343354@nixpkgs.nixlore.dev> <343354.rc1770583102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343354#discussion_r1771054361
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/morecantile/default.nix b/pkgs/development/python-modules/morecantile/default.nix
> @@ -42,6 +43,15 @@ buildPythonPackage rec {
> [...]
> +  disabledTests =
> +    if stdenv.isDarwin then
> +      [
> +        # touches network
> +        "test_tiles_when_tms_bounds_and_provided_bounds_cross_antimeridian"
> +      ]
> +    else
> +      [ ];

TIL `lib.optionals`, handy :-)
