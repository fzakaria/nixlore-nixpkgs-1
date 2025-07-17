From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Thu, 17 Jul 2025 04:44:15 +0000
Message-ID: <406568.rc2212241549@nixpkgs.nixlore.dev>
In-Reply-To: <406568.patch.0ff3ee0540ec@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.patch.0ff3ee0540ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2212241549
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -1,71 +1,207 @@
> [...]
> +Nixpkgs variants are not free: they require re-evaluating Nixpkgs. Where possible, import Nixpkgs once, with the desired configuration.
> +:::
> 
> -Please consult [GPUs supported](https://en.wikipedia.org/wiki/CUDA#GPUs_supported)
> -for your specific card(s).
> +#### Using `cudaPackages.pkgs` {#cuda-using-cudapackages-pkgs}
> +
> +Each CUDA package set has a `pkgs` attribute, which is a variant of Nixpkgs where the enclosing CUDA package set is made the default CUDA package set. This was done primarily to avoid package set leakage, wherein a member of a non-default CUDA package set has a (potentially transitive) dependency on a member of the default CUDA package set.

```suggestion
Each CUDA package set has a `pkgs` attribute, which is a variant of Nixpkgs in which the enclosing CUDA package set becomes the default. This was done primarily to avoid package set leakage, wherein a member of a non-default CUDA package set has a (potentially transitive) dependency on a member of the default CUDA package set.
```

Reworded to avoid saying "CUDA package set" twice.
