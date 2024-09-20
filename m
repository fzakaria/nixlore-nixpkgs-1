From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Fri, 20 Sep 2024 21:17:54 +0000
Message-ID: <339619.rc1769266762@nixpkgs.nixlore.dev>
In-Reply-To: <339619.rc1767820732@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.rc1767820732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1769266762
X-GitHub-Login: ConnorBaker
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

> Why are we referring to `prevAttrs` here?

The `override` attribute also accepts a function of the form `prevAttrs: <attr set>`, where `prevAttrs` is the previous set of attributes passed to (or resolved by) `callPackage`.

> I suspect we actually want `s/prevAttrs.cudaPackages/finalAttrs/` here?

The `cudaPackages` provided to `opencv4` should be the one given by top-level (or the one automatically provided by `callPackage`) when `useOpenCVDefaultCuda` is true, thus essentially passing through the previous value for `cudaPackages`. When `useOpenCVDefaultCuda` is false, `cudaPackages` should be the version of `cudaPackages` from the enclosing scope (e.g., `cudaPackages_11_8` if the derivation is from `cudaPackages_11_8.tests.<whatever>`).

> Also why do we need this branch, we `cudaPackages` passed from the caller aren't enough? What exactly are we testing here

In short, it's a matrix of tests of packages against versions of the `cudaPackages` package set.

Because the tests exist in each `cudaPackages*` package set, it makes sense to have a copy of the test which builds not with the `cudaPackages` argument supplied at the top-level or by `callPackage`, but with the `cudaPackages` from the enclosing scope. In this way, we're testing a single package (well, in the case of this PR, OpenCV and PyTorch) against multiple different versions of CUDA.

If we want to hold the version of `cudaPackages` used by both packages fixed (meaning they are either set to some specific version at the top-level due to compatibility requirements or use the default version by way of `cudaPackages` being populated by `callPackage`), it doesn't make sense for the test to live in `cudaPackages.tests` because the tests are irrespective of the version of `cudaPackages`.

Does that make sense?
