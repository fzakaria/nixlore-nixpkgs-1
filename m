From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: add missing cuda libraries
Date: Mon, 20 Jan 2025 05:58:58 +0000
Message-ID: <375186.rc1921836192@nixpkgs.nixlore.dev>
In-Reply-To: <375186.patch.f9c16aa47688@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev> <375186.patch.f9c16aa47688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186#discussion_r1921836192
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
> @@ -12,8 +13,24 @@
> [...]
> +      (lib.getLib libcufft) # libcufft.so
> +      (lib.getLib libcusolver) # libcusolver.so
> +      (lib.getLib libcusparse) # libcusparse.so
> +      (lib.getLib nccl) # libnccl.so
> +      (lib.getLib libnvjitlink) # libnvJitLink.so
> +      (lib.getLib addDriverRunpath.driverLink) # libcuda.so
> +    ]
> +  );

Probably this should be shared with jax-cuda12-pjrt? Suggestions for how to do so welcome (`passthru`?).
