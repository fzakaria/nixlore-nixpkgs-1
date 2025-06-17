From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 17 Jun 2025 15:02:19 +0000
Message-ID: <406568.rc2152509369@nixpkgs.nixlore.dev>
In-Reply-To: <406568.rc2152499108@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.rc2152499108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2152509369
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -1,69 +1,195 @@
> [...]
> +As indicated by the underscore prefix, `_cuda` is an implementation detail and no guarantees are provided with respect to its stability or API. The `_cuda` attribute set is exposed only to ease creation or modification of CUDA package sets by expert, out-of-tree users.
> +:::
> +
> +:::{.note}
> +The `_cuda` attribute set fixed-point should be modified through its `extend` attribute.
> +:::
> +
> +The `_cuda.fixups` attribute set is a mapping from package name to a `callPackage`-able expression which will be provided to `overrideAttrs` on the result of our generic builder.

The paragraph might benefit from reiterating that

- fixups are an internal concept
- fixups are used to provide extra arguments to `mkDerivation` based on the package's `pname`
- fixups are applied late/after extensions
