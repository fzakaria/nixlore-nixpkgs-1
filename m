From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_{10*,11*}: warn about upcoming removal
Date: Sun, 15 Sep 2024 19:02:53 +0000
Message-ID: <342112.rc1760272334@nixpkgs.nixlore.dev>
In-Reply-To: <342112.rc1760263389@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev> <342112.rc1760263389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112#discussion_r1760272334
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -123,4 +123,6 @@ let
>      fixedPoints.extends composedExtension passthruFunction
>    );
>  in
> -cudaPackages
> +lib.warnIf (lib.versionOlder cudaVersion "12.0" && config.allowAliases)

In the PR/commit message I gave reasons for choosing 12.0 as a baseline rather than 11.4. By the time of 25.05’s release, 11.x will all depend on GCC versions that are unsupported upstream, which could result in old GCC versions sticking around solely for obsolete versions of CUDA.

Picking the policy listed in the release notes currently in this PR also helps us establish expectations for whether we will be obligated in future to keep an indefinitely‐growing list of versions of CUDA that haven’t been updated in years and only work with compilers that haven’t been updated in years and don’t have upstream support.

I think it’s better to set those expectations now, unless there’s a strong reason not to do it like this. My survey of the affected packages suggested that there’s only one package in Nixpkgs that is currently pinned to CUDA 11.x and that *may* not support 12.x (but I don’t know whether it does or not).
