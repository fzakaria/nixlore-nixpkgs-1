From: "niggowai" <niggowai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby: add support for vulkan
Date: Wed, 26 Mar 2025 20:55:02 +0000
Message-ID: <393202.rc2014985444@nixpkgs.nixlore.dev>
In-Reply-To: <393202.rc2013134485@nixpkgs.nixlore.dev>
References: <393202@nixpkgs.nixlore.dev> <393202.rc2013134485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393202#discussion_r2014985444
X-GitHub-Login: niggowai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -21,7 +21,8 @@
>    cudaSupport ? config.cudaSupport,
>    rocmSupport ? config.rocmSupport,
>    metalSupport ? stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64,
> -  # one of [ null "cpu" "rocm" "cuda" "metal" ];
> +  vulkanSupport ? true,

I don't think so, since systems with cuda or rocm enabled will also display a warning🙈

The default accelerator could be set to vulkan, however systems without gpu will break then. But its questionable if tabby will be used on a system without gpu.
