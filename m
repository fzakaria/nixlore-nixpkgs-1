From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.1
Date: Fri, 12 Jul 2024 05:42:16 +0000
Message-ID: <319880.c2224752808@nixpkgs.nixlore.dev>
In-Reply-To: <319880@nixpkgs.nixlore.dev>
References: <319880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319880#issuecomment-2224752808
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are all the packages that fail to build legitimate failures as a result of this PR?
>
> i tried to build `python311.pkgs.chromadb` & got this error:
> ```
> Executing pythonRuntimeDepsCheck
> Checking runtime dependencies for chromadb-0.5.3-py3-none-any.whl
>   - chroma-hnswlib==0.7.3 not satisfied by version 0.7.5
> ```
>
> if i update `chromadb` to `0.5.4` then it passes the imports check phase & moves on to running tests.
>
>   update-chromadb-0.5.4.patch
>
> ```
> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> index 50cae5fb0..e848beaa9 100644
> --- a/pkgs/development/python-modules/chromadb/default.nix
> +++ b/pkgs/development/python-modules/chromadb/default.nix
> @@ -50,7 +50,7 @@
> 
>  buildPythonPackage rec {
>    pname = "chromadb";
> -  version = "0.5.3";
> +  version = "0.5.4";
>    pyproject = true;
> 
>    disabled = pythonOlder "3.9";
> @@ -59,13 +59,13 @@ buildPythonPackage rec {
>      owner = "chroma-core";
>      repo = "chroma";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-czDL2b+Jj7mrYZCTfnaZArkOHBaWyTV0BTE2wvykHps=";
> +    hash = "sha256-wzfzuWuNqLAjfAZC38p1iTtJHez/pJ9Ncgeo23o1dMo=";
>    };
> 
>    cargoDeps = rustPlatform.fetchCargoTarball {
>      inherit src;
>      name = "${pname}-${version}";
> -    hash = "sha256-eTVT1yowuDsajjceWojdUdX466FKneUt1i5QipBFdp4=";
> +    hash = "sha256-0OE2i29oE6RpJRswQWI8+5dbA6lOWd3nhqe1RGlnjhk=";
>    };
> 
>    pythonRelaxDeps = [ "orjson" ];
> ```
>
>

Fixed in https://github.com/NixOS/nixpkgs/pull/326337
Can you please review it so we can merge it ?
