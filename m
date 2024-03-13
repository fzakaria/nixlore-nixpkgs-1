From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: unbreak cuda
Date: Wed, 13 Mar 2024 22:30:52 +0000
Message-ID: <295653.rc1523987260@nixpkgs.nixlore.dev>
In-Reply-To: <295653.rc1523840888@nixpkgs.nixlore.dev>
References: <295653@nixpkgs.nixlore.dev> <295653.rc1523840888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295653#discussion_r1523987260
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -12,19 +12,24 @@
> [...]
>  
>  , config
>  
>  # CUDA-only dependencies:
> -, addOpenGLRunpath ? null
> -, cudaPackages ? {}
> +, addDriverRunpath
> +, autoAddDriverRunpath ? cudaPackages.autoAddDriverRunpathHook or cudaPackages.autoAddOpenGLRunpathHook

The PR is more involved than just a rename, but I think it's pretty much ready to be merged: https://github.com/NixOS/nixpkgs/pull/281576. Been yak shaving this for way too long
