From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python312Packages.dask: 2024.12.1 -> 2025.1.0
Date: Sun, 09 Feb 2025 08:15:32 +0000
Message-ID: <380052.rc1948033698@nixpkgs.nixlore.dev>
In-Reply-To: <380052.rc1948002604@nixpkgs.nixlore.dev>
References: <380052@nixpkgs.nixlore.dev> <380052.rc1948002604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380052#discussion_r1948033698
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
> @@ -53,8 +53,8 @@ buildPythonPackage rec {
>      io = [ pyarrow ];
>    };
>  
> -  checkInputs = [
> -    dask-histogram
> +  nativeCheckInputs = [
> +    # dask-histogram

It causes an infinite recursion. I added a comment.
