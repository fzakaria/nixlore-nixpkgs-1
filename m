From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Sat, 21 Jun 2025 14:18:15 +0000
Message-ID: <397611.rc2160049475@nixpkgs.nixlore.dev>
In-Reply-To: <397611.rc2154288066@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev> <397611.rc2154288066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#discussion_r2160049475
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -110,17 +110,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      [
>        libffi
>        (python3.withPackages (
>          pp: with pp; [
>            click
> +          pip
> +          setuptools
> +          wheel

They should probably not be added unless `enablePython` is `true`.
