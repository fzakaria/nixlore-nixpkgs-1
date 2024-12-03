From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: 46.2 -> 47.0
Date: Tue, 03 Dec 2024 10:43:26 +0000
Message-ID: <353971.rc1867480965@nixpkgs.nixlore.dev>
In-Reply-To: <353971.patch.d910dbe90b66@nixpkgs.nixlore.dev>
References: <353971@nixpkgs.nixlore.dev> <353971.patch.d910dbe90b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353971#discussion_r1867480965
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -46,19 +48,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    outputHashes = {
> -      "cairo-rs-0.20.0" = "sha256-us8Q1cqHbs0wSfMcRgZx7wTqSagYkLv/aNI8Fle2nNk=";
> -      "gdk4-0.9.0" = "sha256-a+fkiCilKbq7sBHZ9Uvq9a/qqbsVomxG6K07B5f4eYM=";
> -      "libadwaita-0.7.0" = "sha256-gfkaj/BIqvWj1UNVAGNNXww4aoJPlqvBwIRGmDiv48E=";
> -    };
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src pname version;
> +    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";

https://github.com/NixOS/nixpkgs/pull/350541
