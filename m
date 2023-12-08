From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai-triton: 2.0.0 -> 2.1.0
Date: Fri, 08 Dec 2023 21:50:16 +0000
Message-ID: <272364.rc1421053801@nixpkgs.nixlore.dev>
In-Reply-To: <272364.rc1420477035@nixpkgs.nixlore.dev>
References: <272364@nixpkgs.nixlore.dev> <272364.rc1420477035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272364#discussion_r1421053801
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -34,35 +36,32 @@ let
>    # pkgsTargetTarget maybe doesn't matter, because ptxas compiles programs to
>    # be executed on the GPU.
>    # Cf. https://nixos.org/manual/nixpkgs/unstable/#sec-cross-infra
> -  ptxas = "${pkgsTargetTarget.cudaPackages.cuda_nvcc}/bin/ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)
> +  ptxas = "${cudaPackages.cuda_nvcc}/bin/ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)

Why are we removing ``pkgsTargetTarget``?
