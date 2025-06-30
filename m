From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Mon, 30 Jun 2025 21:43:49 +0000
Message-ID: <406675.c3020903099@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3020903099
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @chrisportela - it doesn't help you I guess but I got it working on my system with your tips ✨ 

can't remember where I found it now, but I just need to add

```
export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath [  pkgs.cudatoolkit.lib pkgs.cudaPackages.cuda_nvml_dev ]}:/run/opengl-driver/lib"
``` 

to my shell - I think the real magic is the last part since it looks like all the nvidia drivers end up there anyway.
