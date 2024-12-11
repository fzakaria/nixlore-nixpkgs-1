From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Enable NixOS cross-compiling from aarch64-linux to x86_64-linux and vice versa
Date: Wed, 11 Dec 2024 20:06:36 +0000
Message-ID: <363935.rc1880845319@nixpkgs.nixlore.dev>
In-Reply-To: <363935.patch.c34cffc0ac1d@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev> <363935.patch.c34cffc0ac1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935#discussion_r1880845319
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
> @@ -24,7 +24,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-yLKt/Xml7ig6QG3T5Qn39tW7U5NIN1hSOaLiSRMiy5I=";
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +
> +  buildInputs = [python3] ++ lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  buildInputs = [ python3 ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
Formatting nit
