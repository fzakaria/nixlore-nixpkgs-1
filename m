From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Thu, 12 Dec 2024 09:00:41 +0000
Message-ID: <363130.rc1881655794@nixpkgs.nixlore.dev>
In-Reply-To: <363130.rc1879167137@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev> <363130.rc1879167137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#discussion_r1881655794
X-GitHub-Login: natsukium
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

I'll delete this comment as it causes confusion.

> I propose that we merge this PR along with written guidance to maintainers on migrating.

Do you mean to add in the release notes that it is not necessary to explicitly add `jaxlib` as a dependency for packages that depend on `jax`?
