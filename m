From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Wed, 25 Dec 2024 21:25:23 +0000
Message-ID: <366528.rc1897480358@nixpkgs.nixlore.dev>
In-Reply-To: <366528.patch.cfd773a632d0@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.patch.cfd773a632d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1897480358
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
> @@ -44,9 +45,21 @@
> [...]
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  # Ease adding CUDA support. See:
> +  # https://github.com/lammps/lammps/issues/4420
> +  stdenv' =
> +    if !(builtins.isNull overrideStdenv) then
> +      overrideStdenv
> +    else if (extraCmakeFlags.GPU_API or "") == "cuda" then

You could make it the CUDA build depended on `config.cudaSupport` , add conditionals in the derivation to configure it accordingly. I.e. this would switch on CUDA support automatically if it is turned on globally.
