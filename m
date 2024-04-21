From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Sun, 21 Apr 2024 03:05:13 +0000
Message-ID: <305300.rc1573557667@nixpkgs.nixlore.dev>
In-Reply-To: <305300.patch.6aa41d8cca12@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.patch.6aa41d8cca12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1573557667
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  glm,
> +  cxxopts,
> +  config,
> +  # Upstream has rocm/hip support, too. anyone?
> +  cudaSupport ? config.cudaSupport,
> +  cudaPackages,
> +  autoAddDriverRunpath,
> +  cmakeFlags ? [ ], # There's some interesting flags like OPENSPLAT_BUILD_SIMPLE_TRAINER or OPENSPLAT_MAX_CUDA_COMPATIBILITY

Why not to make such things more explicit instead?

If anything, we have  `overrideAttrs`.
