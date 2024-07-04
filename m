From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Thu, 04 Jul 2024 14:28:06 +0000
Message-ID: <323056.rc1665788804@nixpkgs.nixlore.dev>
In-Reply-To: <323056.rc1665672625@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.rc1665672625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1665788804
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -140,17 +140,15 @@ in
>  goBuild ((lib.optionalAttrs enableRocm {
>    ROCM_PATH = rocmPath;
>    CLBlast_DIR = "${clblast}/lib/cmake/CLBlast";
> -}) // (lib.optionalAttrs enableCuda {
> -  CUDA_LIB_DIR = "${cudaToolkit}/lib";

The CUDA build succeeds without this
