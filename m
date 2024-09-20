From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Fri, 20 Sep 2024 02:04:06 +0000
Message-ID: <339619.rc1767821701@nixpkgs.nixlore.dev>
In-Reply-To: <339619.rc1767820732@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.rc1767820732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1767821701
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/tests/opencv-and-torch/default.nix b/pkgs/development/cuda-modules/tests/opencv-and-torch/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +writeGpuTestPython {
> +  name = if openCVFirst then "${openCVName}-then-${torchName}" else "${torchName}-then-${openCVName}";
> +  libraries =
> +    # NOTE: These are purposefully in this order.
> +    pythonPackages:
> +    let
> +      effectiveOpenCV = pythonPackages.opencv4.override (prevAttrs: {
> +        cudaPackages = if useOpenCVDefaultCuda then prevAttrs.cudaPackages else cudaPackages;

Also why do we need this branch, we `cudaPackages` passed from the caller aren't enough? What exactly are we testing here
