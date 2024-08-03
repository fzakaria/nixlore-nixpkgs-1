From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.vector: clean and fix
Date: Sat, 03 Aug 2024 08:08:13 +0000
Message-ID: <331865.rc1702611863@nixpkgs.nixlore.dev>
In-Reply-To: <331865.rc1702424548@nixpkgs.nixlore.dev>
References: <331865@nixpkgs.nixlore.dev> <331865.rc1702424548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331865#discussion_r1702611863
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
> @@ -1,58 +1,77 @@
> [...]
>      packaging
>    ];
>  
> -  checkInputs = [
> +  nativeCheckInputs = [
>      awkward
> +    dask-awkward
>      notebook

I agree, it doesn't appear on the [pyproject.toml](https://github.com/scikit-hep/vector/blob/v1.4.1/pyproject.toml).
However, a test fails without it:
https://pastebin.com/fv4DF5Sy
