From: "YanniPapandreou" <YanniPapandreou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ward: fix broken build
Date: Mon, 06 May 2024 16:17:34 +0000
Message-ID: <307318.rc1591247239@nixpkgs.nixlore.dev>
In-Reply-To: <307318.rc1582051823@nixpkgs.nixlore.dev>
References: <307318@nixpkgs.nixlore.dev> <307318.rc1582051823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307318#discussion_r1591247239
X-GitHub-Login: YanniPapandreou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ward/default.nix b/pkgs/development/python-modules/ward/default.nix
> @@ -36,7 +36,15 @@ buildPythonPackage rec {
>      rich
>      tomli
>      pprintpp
> -    cucumber-tag-expressions
> +    (cucumber-tag-expressions.overridePythonAttrs (_: rec {

Understood, thanks for opening an issue upstream! Could I try changing the version constraints in the derivation?
