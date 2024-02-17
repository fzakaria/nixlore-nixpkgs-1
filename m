From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: init at v0.3.1 with rocm support
Date: Sat, 17 Feb 2024 13:38:05 +0000
Message-ID: <283842.rc1493338448@nixpkgs.nixlore.dev>
In-Reply-To: <283842.patch.dac6982f9125@nixpkgs.nixlore.dev>
References: <283842@nixpkgs.nixlore.dev> <283842.patch.dac6982f9125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842#discussion_r1493338448
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +  # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.
> +  PYTORCH_ROCM_ARCH = lib.optionalString rocmSupport (lib.strings.concatStringsSep ";" (
> +    if gpuTargets != [ ] then
> +      gpuTargets
> +    else
> +      # vllm supports less gpu targets than rocm clr, supported target list is taken from ROCM_SUPPORTED_ARCHS in setup.py
> +      lib.lists.intersectLists rocmPackages.clr.gpuTargets ["gfx90a" "gfx908" "gfx906" "gfx1030" "gfx1100"]

Looks like vllm setup.py calculates the intersection by itself now, this needs to be removed.
