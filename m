From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: Split python module into separate derivation
Date: Sun, 02 Feb 2025 19:55:56 +0000
Message-ID: <370251.rc1938565689@nixpkgs.nixlore.dev>
In-Reply-To: <370251.patch.564ca09a2798@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev> <370251.patch.564ca09a2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251#discussion_r1938565689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
> @@ -103,7 +104,7 @@ buildPythonPackage rec {
>        # import from $out
>        rm -r mapnik
>      ''
> -    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    + lib.optionalString python.stdenv.hostPlatform.isDarwin ''

python.stdenv and stdenv should always match
