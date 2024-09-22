From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boilr: run nixfmt; fix build
Date: Sun, 22 Sep 2024 11:13:14 +0000
Message-ID: <343286.rc1770525247@nixpkgs.nixlore.dev>
In-Reply-To: <343286.patch.5a44a67c8737@nixpkgs.nixlore.dev>
References: <343286@nixpkgs.nixlore.dev> <343286.patch.5a44a67c8737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343286#discussion_r1770525247
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boilr/package.nix b/pkgs/by-name/bo/boilr/package.nix
> @@ -38,10 +39,22 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
> [...]
>      owner = "PhilipK";
>      repo = "BoilR";
> -    rev = "v.${version}";
> +    rev = "refs/tags/v.${version}";
>      hash = "sha256-bwCTsoZ/9TeO3wyEcOqxKePnj9glsDXWUBCLd3nVT80=";
>    };
>  
> +  postPatch = ''

This is too tricky. Why not using `cargoPatches`?
