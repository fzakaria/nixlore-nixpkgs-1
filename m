From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Mon, 20 Nov 2023 22:45:53 +0000
Message-ID: <268746.rc1399838572@nixpkgs.nixlore.dev>
In-Reply-To: <268746.patch.643464269f67@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.patch.643464269f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1399838572
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -1,5 +1,12 @@
>  { stdenv, lib, fetchFromGitHub, fetchpatch, buildPythonPackage, python,
> -  config, cudaSupport ? config.cudaSupport, cudaPackages, magma,
> +  config, cudaSupport ? config.cudaSupport, cudaPackages,
> +  effectiveMagma ?
> +  if cudaSupport then magma-cuda-static
> +  else if rocmSupport then magma-hip
> +  else magma,

See previous comment.
