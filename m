From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchWithRocm: mark as broken
Date: Sun, 09 Jun 2024 11:14:45 +0000
Message-ID: <318338.rc1632237915@nixpkgs.nixlore.dev>
In-Reply-To: <318338.rc1632237709@nixpkgs.nixlore.dev>
References: <318338@nixpkgs.nixlore.dev> <318338.rc1632237709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318338#discussion_r1632237915
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -201,6 +201,7 @@ let
>        MPISupport && cudaSupport && (mpi.cudatoolkit != cudaPackages.cudatoolkit);
>      "Magma cudaPackages does not match cudaPackages" =
>        cudaSupport && (effectiveMagma.cudaPackages != cudaPackages);
> +    "Rocm support is currently broken because `rocmPackages.hipblaslt` is broken. (2024-06-09)" = rocmSupport;

I agree. I chose this wording because the linked comment suggested that the package was broken.
Maybe `unavailable` is a better term ?
