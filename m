From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: relax CUDA version requirements
Date: Tue, 17 Oct 2023 19:04:24 +0000
Message-ID: <261656.rc1362629861@nixpkgs.nixlore.dev>
In-Reply-To: <261656.patch.fedb6672ff64@nixpkgs.nixlore.dev>
References: <261656@nixpkgs.nixlore.dev> <261656.patch.fedb6672ff64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261656#discussion_r1362629861
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -111,7 +111,7 @@ let
>    brokenConditions = attrsets.filterAttrs (_: cond: cond) {
>      "CUDA and ROCm are not mutually exclusive" = cudaSupport && rocmSupport;
>      "CUDA is not targeting Linux" = cudaSupport && !stdenv.isLinux;
> -    "Unsupported CUDA version" = cudaSupport && (cudaPackages.cudaMajorVersion != "11");
> +    "Unsupported CUDA version" = cudaSupport && !(cudaPackages.cudaMajorVersion == "11" || cudaPackages.cudaMajorVersion == "12");

Maybe `!(builtins.elem cudaMajorVersion [ "11" "12" ])`
