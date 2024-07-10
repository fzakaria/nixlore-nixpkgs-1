From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Wed, 10 Jul 2024 18:51:14 +0000
Message-ID: <324672.rc1672791657@nixpkgs.nixlore.dev>
In-Reply-To: <324672.rc1670934326@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev> <324672.rc1670934326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#discussion_r1672791657
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -77,7 +89,6 @@ buildPythonPackage rec {
>  
>    NVCC = "${lib.getExe cudaPackages.cuda_nvcc}"; # FIXME: splicing/buildPackages
>    CUDA_PATH = "${cudatoolkit-joined}";

Ideally we'd get rid of the symlinkJoin and move everything to buildInputs
