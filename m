From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Wed, 11 Dec 2024 08:31:34 +0000
Message-ID: <363130.rc1879609743@nixpkgs.nixlore.dev>
In-Reply-To: <363130.rc1879167137@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev> <363130.rc1879167137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#discussion_r1879609743
X-GitHub-Login: GaetanLepage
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

Yes, from my understanding, we will be able to get rid of specifying `jaxlib` in downstream packages.
