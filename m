From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.dm-haiku: 0.10.0 -> 0.11.0
Date: Wed, 10 Jan 2024 15:38:18 +0000
Message-ID: <279901.rc1447560394@nixpkgs.nixlore.dev>
In-Reply-To: <279901.rc1447515448@nixpkgs.nixlore.dev>
References: <279901@nixpkgs.nixlore.dev> <279901.rc1447515448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279901#discussion_r1447560394
X-GitHub-Login: GaetanLepage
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

Now I know !
Done.
