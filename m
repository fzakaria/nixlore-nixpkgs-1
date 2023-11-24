From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Fri, 24 Nov 2023 17:11:37 +0000
Message-ID: <267247.c1825931418@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1825931418
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest commit implements the "late-binding" approach, with a separate setup hook for cuda compat. It's been tested on a Jetson Orin with jetpack-nixos with a companion patch to make lib_nvrm* available in `/run/opengl-driver` (https://github.com/yannham/jetpack-nixos/commit/3597cae0ae48abda3ff9de50ed5cc6d697204798):

```console
$ nix build .#cudaPackages_12_0.saxpy --impure
[...]
$ ./result/bin/saxpy
Start
Runtime version: 12000
Driver version: 12000
Host memory initialized, copying to the device
Scheduled a cudaMemcpy, calling the kernel
Scheduled a kernel call
Max error: 0.000000
```

I'll test a meatier example soon, such as https://github.com/ConnorBaker/nix-cuda-test, but I need to receive extra storage first :stuck_out_tongue:
