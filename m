From: "elpdt852" <elpdt852@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai-triton: 2.0.0 -> 2.1.0
Date: Fri, 15 Dec 2023 20:46:38 +0000
Message-ID: <272364.rc1428465241@nixpkgs.nixlore.dev>
In-Reply-To: <272364.patch.2b25625c1f60@nixpkgs.nixlore.dev>
References: <272364@nixpkgs.nixlore.dev> <272364.patch.2b25625c1f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272364#discussion_r1428465241
X-GitHub-Login: elpdt852
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -23,46 +24,32 @@
> [...]
> -    #   hash = "sha256-f0shIqHJkVvuil2Yku7vuqWFn7VCRKFSFjYRlwx25ig=";
> -    # })
> +    # fix overflow error
> +    (fetchpatch {
> +      url = "https://github.com/openai/triton/commit/52c146f66b79b6079bcd28c55312fc6ea1852519.patch";
> +      hash = "sha256-098/TCQrzvrBAbQiaVGCMaF3o5Yc3yWDxzwSkzIuAtY=";
> +    })
>    ] ++ lib.optionals (!cudaSupport) [

I think bumping `openai-triton` to `2.1.0` broke the cuda variant of this package. When `cudaSupport = true`, this patch is not applied and causes it to attempt to fetch from `https://conda.anaconda.org` outside of the FOD which doesn't have internet access.

This happens if `cudaPackages.cuda_nvcc` ptxas doesn't match exactly `12.1.105`:
https://github.com/openai/triton/blob/v2.1.0/python/setup.py#L140

This used to work in `2.0.0` without the `./000-dont-download-ptxas.patch` because it didn't have the version check:
https://github.com/openai/triton/blob/v2.0.0/python/setup.py#L111

I think we should always apply the patch, even in the cuda case for `v2.1.0`. Looking forward, @SomeoneSerge 's PR can let us remove the patch in a later version:
https://github.com/openai/triton/pull/2546
