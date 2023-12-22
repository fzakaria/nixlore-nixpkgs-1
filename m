From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 22 Dec 2023 03:55:04 +0000
Message-ID: <275947.rc1434695233@nixpkgs.nixlore.dev>
In-Reply-To: <275947.patch.497f6119e2cc@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.patch.497f6119e2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1434695233
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/backend-stdenv.nix b/pkgs/development/cuda-modules/backend-stdenv.nix
> @@ -15,25 +16,35 @@ let
>    # The target platform of buildPackages.gcc is our host platform, so its
>    # .lib output should be the libstdc++ we want to be writing in the runpaths
>    # Cf. https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164564576
> -  nixpkgsCompatibleLibstdcxx = buildPackages.gcc.cc.lib;
> +  ccForLibs = stdenv.cc.cc;

Ooff... in the hindsight, but `buildpackages` and `stdenv.cc` are wrong. Or rather, they're the right to use for something called `backendStdenv`, but they're the wrong thing to record in `cuda_nvcc` or in `setupCudaHook`
