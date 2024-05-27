From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: fix build with CUDA 12.4
Date: Mon, 27 May 2024 18:05:26 +0000
Message-ID: <314711.rc1616303874@nixpkgs.nixlore.dev>
In-Reply-To: <314711.rc1616110292@nixpkgs.nixlore.dev>
References: <314711@nixpkgs.nixlore.dev> <314711.rc1616110292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314711#discussion_r1616303874
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
> @@ -77,11 +85,7 @@ stdenv.mkDerivation rec {
>      # https://github.com/dmlc/xgboost/blob/ccf43d4ba0a94e2f0a3cc5a526197539ae46f410/CMakeLists.txt#L145
>      "-DCMAKE_C_COMPILER=${cudaPackages.backendStdenv.cc}/bin/gcc"
>      "-DCMAKE_CXX_COMPILER=${cudaPackages.backendStdenv.cc}/bin/g++"
> -  ] ++ lib.optionals
> -    (cudaSupport
> -      && lib.versionAtLeast cudaPackages.cudatoolkit.version "11.4.0")
> -    [ "-DBUILD_WITH_CUDA_CUB=ON" ]

Added https://github.com/NixOS/nixpkgs/pull/314711/commits/d484d98d9334efa4abefd4d9e4110c266949c29f -- thoughts?
