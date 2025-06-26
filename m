From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Thu, 26 Jun 2025 16:39:35 +0000
Message-ID: <406675.c3009093709@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3009093709
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On another computer running NixOS 25.05 with a 3080ti I have successfully built a version of `vllm`. For actually running a model it seems like you still need to set some environment variables ("$CUDA_HOME") to get it to work because otherwise it cannot detect CUDA, which I thought was strange. The issue with `einops` is still there so you have to disable checks to finish building it. 

I managed to get it to load a few small models and test their responses.

**On the system with the 5090** I `nix copy`'d the result and it began loading the model but then failed because it complained that it did not support `sm_120`.

Reviewing some other issues/discussions I am trying to run a build without specifying the `cudaCapabilities` which should include the `+PTX` versions that was suggested as a solution to getting PyTorch to support `sm_120`.

That's currently building right now; very slowly at `--cores 2` because the first time it OOM'd.
