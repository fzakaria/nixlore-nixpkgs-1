From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Wed, 11 Dec 2024 02:43:36 +0000
Message-ID: <363130.rc1879243821@nixpkgs.nixlore.dev>
In-Reply-To: <363130.rc1879167137@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev> <363130.rc1879167137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#discussion_r1879243821
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -49,16 +48,16 @@ buildPythonPackage rec {
>    # jaxlib is _not_ included in propagatedBuildInputs because there are
>    # different versions of jaxlib depending on the desired target hardware. The
>    # JAX project ships separate wheels for CPU, GPU, and TPU.
> -  propagatedBuildInputs = [
> +  dependencies = [
> +    jaxlib

> Is this comment and https://github.com/NixOS/nixpkgs/pull/156808 no longer relevant now that jax depends on jaxlib directly with the [CUDA plugin change](https://jax.readthedocs.io/en/latest/changelog.html#jax-0-4-30-june-18-2024) in 0.4.30?

That is also my understanding

> I was sitting on a PR removing jaxlib from {dm-haiku, equinox, flax, optax, etc.} but I guess it's no longer relevant. And should packages depending on jax also put jaxlib in their dependencies after this PR or is that no longer necessary as jax itself now depends on jaxlib?

I agree that this situation is a bit confusing currently. I propose that we merge this PR along with written guidance to maintainers on migrating.
