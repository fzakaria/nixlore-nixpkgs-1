From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages_12: 12.4 -> 12.8
Date: Tue, 04 Mar 2025 17:31:10 +0000
Message-ID: <386983.c2698417977@nixpkgs.nixlore.dev>
In-Reply-To: <386983@nixpkgs.nixlore.dev>
References: <386983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386983#issuecomment-2698417977
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> onnxruntime needs to be built from master to work with CUDA 12.8 and needs separate compilation, which should be a blocker for changing the default version. (I’m writing docs about release gating depending on the state of several widely used packages so we can have clearer guidance.)

I will look into building `onnxruntime`

> Additionally, check the support guidelines NVIDIA publishes — IIRC they release new builds of cuDNN in tandem with CUDA because each release has a supported range of versions. That usually means cuDNN should be updated with CUDA — it’s not enough to just change the max CUDA version field unless it aligns with whatever NVIDIA is saying is supported.

I think you are referring to the bump of `maxCudaVersion` in cudnn 8.9.x from `12.4` to `12.8`: according to [the documentation](https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-897/support-matrix/index.html) the max supported cuda version is 12.2 - so this already has been bumped from 12.2. to 12.4 earlier by someone else. I bumped it further to 12.8 because as far as I can see this particular version `cudnn_8_9` is only relevant for `python3Packages.cupy` and this builds fine with `cudaPackage_12_8.cudnn_8_9`.

> Also, what config are you using to run nixpkgs-review?

`{ allowUnfree = true; cudaSupport = true; }`
