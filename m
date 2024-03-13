From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: unbreak cuda
Date: Wed, 13 Mar 2024 19:55:47 +0000
Message-ID: <295653.rc1523840888@nixpkgs.nixlore.dev>
In-Reply-To: <295653.patch.6cf1820d4d28@nixpkgs.nixlore.dev>
References: <295653@nixpkgs.nixlore.dev> <295653.patch.6cf1820d4d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295653#discussion_r1523840888
X-GitHub-Login: samuela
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

Why do we have to search b/w two different names here? Shouldn't this be standardized?
