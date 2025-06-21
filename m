From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: oneapi version support?
Date: Sat, 21 Jun 2025 20:43:04 +0000
Message-ID: <327999.c2993763102@nixpkgs.nixlore.dev>
In-Reply-To: <327999@nixpkgs.nixlore.dev>
References: <327999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327999#issuecomment-2993763102
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peigongdsd, @stereomato: If `libze_intel_gpu.so*` is not found, then either `intel-compute-runtime.drivers` is not part of your configuration, or ollama doesn't know where to find these files. (The drivers are only included in `intel-compute-runtime.drivers`, not `intel-compute-runtime`.)

A quick fix is to run ollama as follows:
```
LD_LIBRARY_PATH=/nix/store/qar3dlapf91dcg6jbg78ll856jdzll8x-intel-compute-runtime-25.18.33578.6-drivers/lib/ OLLAMA_INTEL_GPU=1 OLLAMA_DEBUG=1 ollama serve
```
where `/nix/store/qar3dlapf91dcg6jbg78ll856jdzll8x-intel-compute-runtime-25.18.33578.6-drivers/lib/` is the location of `libze_intel_gpu.so*` on your system (you will have these files if `intel-compute-runtime.drivers` is part of your configuration).
