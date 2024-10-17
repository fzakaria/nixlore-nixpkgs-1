From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.6.3
Date: Thu, 17 Oct 2024 00:35:57 +0000
Message-ID: <344306.rc1803960264@nixpkgs.nixlore.dev>
In-Reply-To: <344306.patch.8cef20fcdd4b@nixpkgs.nixlore.dev>
References: <344306@nixpkgs.nixlore.dev> <344306.patch.8cef20fcdd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344306#discussion_r1803960264
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ninja,
> +  setuptools,
> +  torch,
> +  transformers,
> +  triton,
> +  cudaPackages,
> +  config,
> +  cudaSupport ? config.cudaSupport,

If the package is cuda-only (no rocm and no cpu for example) we might as well ignore these flags (except for `cudaCapabilities`)
