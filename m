From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Sun, 21 Apr 2024 03:42:38 +0000
Message-ID: <305300.rc1573583387@nixpkgs.nixlore.dev>
In-Reply-To: <305300.rc1573557667@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.rc1573557667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1573583387
X-GitHub-Login: jcaesar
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

Ah, right. I only learned about `overrideAttrs` two days ago. ^^ Forgot to apply that knowledge here. Got rid of this line.
(It seems that `simple_trainer` is really an internal tool, and cuda compatibility seems to be handled by other options in nix.)
