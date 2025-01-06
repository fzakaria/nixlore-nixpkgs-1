From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpack-mpi: workaround darwin link error / append '-mpi' to pname
Date: Mon, 06 Jan 2025 18:08:37 +0000
Message-ID: <371421.rc1904475517@nixpkgs.nixlore.dev>
In-Reply-To: <371421.patch.8213eace7818@nixpkgs.nixlore.dev>
References: <371421@nixpkgs.nixlore.dev> <371421.patch.8213eace7818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371421#discussion_r1904475517
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
> @@ -12,14 +12,14 @@
>  assert useMpi -> !blas.isILP64;
>  assert useAccel -> stdenv.hostPlatform.isDarwin;
>  
> -stdenv.mkDerivation rec {
> -  pname = "arpack";
> +stdenv.mkDerivation (final: {

I think common convention is to use:

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

etc.
