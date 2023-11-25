From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Sat, 25 Nov 2023 18:25:49 +0000
Message-ID: <269639.c1826392763@nixpkgs.nixlore.dev>
In-Reply-To: <269639@nixpkgs.nixlore.dev>
References: <269639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639#issuecomment-1826392763
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TF seems to have [introduced CUDA 12 support](https://github.com/tensorflow/tensorflow/commit/3de44168950a5972ba4cfa7e3c6cbf4cffa67fe6) in version 2.15.0, so if we upgrade TF we can likely get rid of cudaPackagesGoogle. I'm guessing that JAX's CUDA support is constrained by XLA/TF.

I feel like TF has been generally lagging behind and offering a narrower compatibility window, compared to anything else including pytorch. That's the reason we had the overrides inheriting tensorflow-bin's cudaPackages for tensorflow and jax, isn't it? I don't expect this to change. I anticipate that with the next cuda release we'd have to reintroduce the pins
