From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 23 Jan 2024 21:38:22 +0000
Message-ID: <282184.c1906962299@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1906962299
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice find! Huh, very weird. We're building with all the GPU/CUDA flags turned on AFAIK.

I checked their [build script](https://github.com/google/jax/blob/main/build/build.py#L303) and found that there is a bazel flag called `cuda_plugin`. Don't know what it is (maybe related to [this](https://github.com/pytorch/xla/blob/master/docs/pjrt.md)?), but `jaxlib`'s `default.nix` does not have it. I tried to add it and `jaxlib` (more specifically, the `bazel-build` inside it) cannot build any more.

>  Also, it's surprising to me that jaxlib-bin isn't working on your system since upstream builds that and we make only minor modifications

Sorry if I did not make it clear. `jaxlib-bin` can be successfully built on my system. The problem is similar to `jaxlib`, as it cannot be used with CUDA. It just prompts a different error.
