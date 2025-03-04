From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_12: 12.4 -> 12.8
Date: Tue, 04 Mar 2025 14:47:17 +0000
Message-ID: <386983.c2697899661@nixpkgs.nixlore.dev>
In-Reply-To: <386983@nixpkgs.nixlore.dev>
References: <386983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386983#issuecomment-2697899661
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a bunch of problems with CUDA 12.8, which is partly why I reverted the update on https://github.com/ConnorBaker/cuda-packages.

The biggest problem was separate compilation, which as far as I can tell, hasn’t worked in Nixpkgs since it was introduced to CUDA.

onnxruntime needs to be built from master to work with CUDA 12.8 and needs separate compilation, which should be a blocker for changing the default version. (I’m writing docs about release gating depending on the state of several widely used packages so we can have clearer guidance.)

Additionally, check the support guidelines NVIDIA publishes — IIRC they release new builds of cuDNN in tandem with CUDA because each release has a supported range of versions. That usually means cuDNN should be updated with CUDA — it’s not enough to just change the max CUDA version field unless it aligns with whatever NVIDIA is saying is supported.
