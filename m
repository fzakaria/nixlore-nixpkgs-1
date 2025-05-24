From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.granian: use jemalloc hook to fix aarch64-linux
Date: Sat, 24 May 2025 21:26:57 +0000
Message-ID: <410611.rc2105943991@nixpkgs.nixlore.dev>
In-Reply-To: <410611.patch.f3752be2ff1a@nixpkgs.nixlore.dev>
References: <410611@nixpkgs.nixlore.dev> <410611.patch.f3752be2ff1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410611#discussion_r2105943991
X-GitHub-Login: pbsds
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

hydra doesn't show this issue, so it is easy for unknowing contributors to drop this fix
```suggestion
        # otherwise import check on aarch64-linux with 16k page size fails with:
```
