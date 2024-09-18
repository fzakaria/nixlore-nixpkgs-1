From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Wed, 18 Sep 2024 00:12:52 +0000
Message-ID: <339619.rc1764232752@nixpkgs.nixlore.dev>
In-Reply-To: <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1764232752
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -81,6 +81,61 @@ let
>      nccl = final.callPackage ../development/cuda-modules/nccl { };
>      nccl-tests = final.callPackage ../development/cuda-modules/nccl-tests { };
>  
> +    tests = {

Is this `lib.cartesianProduct { openCVFirst = [ true false ]; useOpenCVDefaultCuda = [ true false ]; useTorchDefaultCuda = [ true false ]; }`?
