From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.granian: use jemalloc hook to fix aarch64-linux
Date: Sun, 25 May 2025 02:00:30 +0000
Message-ID: <410611.rc2106062374@nixpkgs.nixlore.dev>
In-Reply-To: <410611.rc2105943991@nixpkgs.nixlore.dev>
References: <410611@nixpkgs.nixlore.dev> <410611.rc2105943991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410611#discussion_r2106062374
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

I think that got added in a tree wide to compile against our jenalloc, not the vendor one, and also fixes this issue. The other packages I looked at didn't have a comment either.

I am not sure about the override. Maybe seeing some env would be better?
