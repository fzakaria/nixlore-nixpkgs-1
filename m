From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.granian: use jemalloc hook to fix aarch64-linux
Date: Mon, 26 May 2025 15:34:34 +0000
Message-ID: <410611.rc2107574606@nixpkgs.nixlore.dev>
In-Reply-To: <410611.rc2105943991@nixpkgs.nixlore.dev>
References: <410611@nixpkgs.nixlore.dev> <410611.rc2105943991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410611#discussion_r2107574606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
> @@ -39,6 +40,16 @@ buildPythonPackage rec {
>      maturinBuildHook
>    ];
>  
> +  buildInputs = [
> +    (rust-jemalloc-sys.overrideAttrs ({ configureFlags, ... }: {
> +      configureFlags = configureFlags ++ [
> +        # otherwise import check fails with:

Also I only tested this on x86_64-linux where the import check also failed.
