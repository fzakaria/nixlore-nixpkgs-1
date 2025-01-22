From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Wed, 22 Jan 2025 18:22:48 +0000
Message-ID: <375175.rc1925774854@nixpkgs.nixlore.dev>
In-Reply-To: <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev> <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#discussion_r1925774854
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -14,48 +15,81 @@
> [...]
> +  wasmSupport ? false,
> +  wabt,
> +  doCheck ? true,
>  }:
>  
>  assert blas.implementation == "openblas" && lapack.implementation == "openblas";
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Maybe switch to the `finalAttrs` pattern. It doesn't have to happen in this PR though, feel free to ignore.
