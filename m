From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.dm-haiku: 0.10.0 -> 0.11.0
Date: Wed, 10 Jan 2024 15:07:46 +0000
Message-ID: <279901.rc1447515448@nixpkgs.nixlore.dev>
In-Reply-To: <279901.patch.53b8616b2d1d@nixpkgs.nixlore.dev>
References: <279901@nixpkgs.nixlore.dev> <279901.patch.53b8616b2d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279901#discussion_r1447515448
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
> @@ -35,7 +36,14 @@ let bsuite = buildPythonPackage rec {
>      hash = "sha256-ak9McvXl7Nz5toUaPaRaJek9lurxiQiIW209GnZEjX0=";
>    };
>  
> -  buildInputs = [
> +  patches = [
> +    (fetchpatch {  # Convert np.int -> np.int32 since np.int is deprecated (https://github.com/google-deepmind/bsuite/pull/48)
> +      url = "https://github.com/google-deepmind/bsuite/pull/48.patch";

`pull/<id>.patch` urls are not immutable, please reference the commit directly.
