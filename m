From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: add missing cuda libraries
Date: Sun, 02 Feb 2025 04:19:31 +0000
Message-ID: <375186.c2629235338@nixpkgs.nixlore.dev>
In-Reply-To: <375186@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186#issuecomment-2629235338
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela I've added tests, as suggested. The reason it wasn't caught by the existing test is quite simple: the current test only does matrix multiplication, which exercises cublas and a few other libraries, but doesn't use libcufft (fft), libcusolver (inverse, logdet, etc.), or libcusparse (sparse operations), so it doesn't error if those libraries are missing.

The updated tests exercise every library* (tested by deleting the corresponding line in `cudaLibPath`) but

- cuda_cupti
- nccl
- libnvjitlink

cupti is profiling tools. nccl is communication collectives for multi-gpu, so hard to test. According to [upstream](https://github.com/jax-ml/jax/blob/d415c80b86b23d449e985037d89e551d41cffa61/jax_plugins/cuda/plugin_setup.py#L54-L74),

> nvjitlink is not a direct dependency of JAX, but it is a transitive dependency via, for example, cuSOLVER.

but I haven't found an operation that actually requires it.

(*libcusolver pulls in libcusparse so the test doesn't error if libcusparse is missing, but it doesn't hurt to be explicit.)
