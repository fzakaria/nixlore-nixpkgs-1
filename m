From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Mon, 13 Nov 2023 17:24:11 +0000
Message-ID: <267247.rc1391442875@nixpkgs.nixlore.dev>
In-Reply-To: <267247.patch.d6c198a5d95f@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev> <267247.patch.d6c198a5d95f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#discussion_r1391442875
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix

I think propagating a different version of `addOpenGLRunpath` might cause conflicts in derivations that explicitly consume their own version.

Initially, I thought that all we'd need is `patchelf --add-needed` with the absolute path to `${cuda_compat}/lib/libcuda.so` in https://github.com/NixOS/nixpkgs/blob/bb142a6838c823a2cd8235e1d0dd3641e7dcfd63/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix. This would ensure that anybody trying to load, for example, `libcudart.so` ends up loading the cuda-compat driver first.

Now I think that might be insufficient (how do we know people don't _try_ to dlopen libcuda directly?) and you're right about overriding `addOpenGLRunpath`. Except we might want to do that on an even more global scale, i.e. we might want to change `pkgs.addOpenGLRunpath` whenever our nixpkgs instantiation happens to target an nvidia jetson (e.g. `config.cudaSupport && hostPlatform.system == "aarch64-linux"`, but also maybe a special flag)

All in all, I think we need to ponder at the available options a bit more. Thank you for starting this!
