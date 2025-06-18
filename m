From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Wed, 18 Jun 2025 10:47:24 +0000
Message-ID: <397611.rc2154288066@nixpkgs.nixlore.dev>
In-Reply-To: <397611.patch.5c40143e100d@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev> <397611.patch.5c40143e100d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#discussion_r2154288066
X-GitHub-Login: Luflosi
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

What happens without these `propagatedBuildInputs`? And are they required even when `enablePython` is `false`?
