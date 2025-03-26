From: "niggowai" <niggowai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby: add support for vulkan
Date: Wed, 26 Mar 2025 06:01:22 +0000
Message-ID: <393202.rc2013444038@nixpkgs.nixlore.dev>
In-Reply-To: <393202.rc2013134485@nixpkgs.nixlore.dev>
References: <393202@nixpkgs.nixlore.dev> <393202.rc2013134485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393202#discussion_r2013444038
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

Do you think it's better to disable vulkanSupport here and then default to vulkan instead of cpu in L50? I don't think every device supports vulkan, but the majority where tabby will be used should benefit from it.
I'm also not aware of an option which shows if the user opts in to use vulkan, like rocm and cuda have.

Coming back to your issue, not enabling vulkan by default should be the cleaner solution.
