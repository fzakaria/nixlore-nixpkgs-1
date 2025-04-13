From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: does not work with datacenter driver
Date: Sun, 13 Apr 2025 21:04:30 +0000
Message-ID: <397065.c2800123656@nixpkgs.nixlore.dev>
In-Reply-To: <397065@nixpkgs.nixlore.dev>
References: <397065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397065#issuecomment-2800123656
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, if I'm not mistaken:

```
$ nix-build -A linuxKernel.packages.linux_5_10.nvidia_dc
$ tree result | grep ml
│   ├── libnvidia-ml.so -> libnvidia-ml.so.1
│   ├── libnvidia-ml.so.1 -> libnvidia-ml.so.565.57.01
│   ├── libnvidia-ml.so.565.57.01
```

It includes `libnvidia-ml.so`. I believe this is the library that implements NVML. Does it also include it for you @yellowhat?
