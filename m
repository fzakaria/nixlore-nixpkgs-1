From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Fri, 09 Feb 2024 10:18:45 +0000
Message-ID: <285249.rc1484124042@nixpkgs.nixlore.dev>
In-Reply-To: <285249.rc1483147532@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev> <285249.rc1483147532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#discussion_r1484124042
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -247,6 +248,9 @@ in buildPythonPackage rec {
>    # Also avoids pytorch exporting the headers of pybind11
>    USE_SYSTEM_PYBIND11 = true;
>  
> +  # NB technical debt: building without NNPACK as workaround for missing `six`
> +  USE_NNPACK = 0;

> What exactly are the implications? CC @samuela

I hadn't heard about NNPACK until trying to isolate the root cause of the build failure here. ["NNPACK is an acceleration package for neural network computations. NNPACK aims to provide high-performance implementations of convnet layers for multi-core CPUs."](https://github.com/Maratyszcza/NNPACK) Without it, PyTorch will fall back to using less efficient convnet algorithms, and it seems to be predominantly of use to mobile developers.

It would be nice to keep it in the build but think we could incur a bit of technical debt for now by building without it, focus on fixing the other build problems and get PyTorch 2.2.0 out the door to the Nix community with all its [fancy new features](https://github.com/pytorch/pytorch/releases/tag/v2.2.0).

@samuela yeah I reckon it's going to be in some submodule's `CMakeLists.txt ` and like @jkachmar suggested include a patch or something. Personally I just really want to use `torch` 2.2.0 with GPU and don't care about NNPACK.
