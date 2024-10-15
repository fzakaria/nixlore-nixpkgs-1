From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: add support for experimental jit compilation
Date: Tue, 15 Oct 2024 13:45:18 +0000
Message-ID: <348786.rc1801202373@nixpkgs.nixlore.dev>
In-Reply-To: <348786.patch.ca75b89e6dca@nixpkgs.nixlore.dev>
References: <348786@nixpkgs.nixlore.dev> <348786.patch.ca75b89e6dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348786#discussion_r1801202373
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -360,6 +371,7 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>      "--enable-framework=${placeholder "out"}/Library/Frameworks"
>    ] ++ optionals (pythonAtLeast "3.13") [
>      (enableFeature enableGIL "gil")
> +    (enableFeature enableJIT "experimental-jit")

We could make `--enable-experimental-jit=yes-off` the default, as in fedora or conda-forge.
In this case, JIT would be enabled when the user sets `PYTHON_JIT=1` without rebuild.
What do you think?
fedora: https://src.fedoraproject.org/rpms/python3.13/blob/rawhide/f/python3.13.spec#_148
conda-forge: https://github.com/conda-forge/python-feedstock/blob/12d71f4a8841a10281c986e82fc4f7c3cab10329/recipe/build_base.sh#L270-L274

But I don't know if it's reproducible, and we need to build it successfully first.🤷
