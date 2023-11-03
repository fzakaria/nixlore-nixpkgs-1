From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming.faster-whisper NixOS Module CUDA acceleration not working.
Date: Fri, 03 Nov 2023 20:47:22 +0000
Message-ID: <264209.c1793076146@nixpkgs.nixlore.dev>
In-Reply-To: <264209@nixpkgs.nixlore.dev>
References: <264209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264209#issuecomment-1793076146
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the SystemD service to include `/dev/nvidia0`, and it didn't help at all. The contents of `/dev/nvidia-caps` are `nvidia-cap1  nvidia-cap2`. Also, I just discovered something new. When running `nvidia-smi` I get 
```
Failed to initialize NVML: Driver/library version mismatch
NVML library version: 545.29
```
So possibly updating this system now broke NVIDIA support and it just so happened to be at the same time I tried to get Whisper working.
