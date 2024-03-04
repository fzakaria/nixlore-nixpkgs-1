From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cdi.dynamic.nvidia: expose driverLink
Date: Mon, 04 Mar 2024 15:50:51 +0000
Message-ID: <291828.rc1511384756@nixpkgs.nixlore.dev>
In-Reply-To: <291828.patch.2a63db4e6f25@nixpkgs.nixlore.dev>
References: <291828@nixpkgs.nixlore.dev> <291828.patch.2a63db4e6f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291828#discussion_r1511384756
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix

Sanity check (using this image: https://gist.github.com/SomeoneSerge/eda63ed8b51b795ab732e678da7d0e11):

```
Loaded image: localhost/docker-pytorch:ijlfl22js4p2lqr8lm1bj2a1ynv381wn
~/Unsorted/docker-pytorch took 2m28s
❯ podman run --rm -it --device=nvidia.com/gpu=all docker-pytorch:ijlfl22js4p2lqr8lm1bj2a1ynv381wn python
Python 3.11.7 (main, Dec  4 2023, 18:10:11) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.cuda.is_available()
False
>>>
❯ sudo nixos-rebuild switch
...
❯ podman run --rm -it --device=nvidia.com/gpu=all docker-pytorch:ijlfl22js4p2lqr8lm1bj2a1ynv381wn python
Python 3.11.7 (main, Dec  4 2023, 18:10:11) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.cuda.is_available()
True
```
