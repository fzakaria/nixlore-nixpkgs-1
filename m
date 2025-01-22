From: "cedric-lamalle" <cedric-lamalle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_cudatoolkit_12.4_=E2=86=92_12.6?=
Date: Wed, 22 Jan 2025 21:34:51 +0000
Message-ID: <374573.c2608318134@nixpkgs.nixlore.dev>
In-Reply-To: <374573@nixpkgs.nixlore.dev>
References: <374573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374573#issuecomment-2608318134
X-GitHub-Login: cedric-lamalle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [https://github.com/ConnorBaker/](https://github.com/ConnorBaker/cuda-packages)

Sorry to bother but I have added to my /etc/nixos/flake.nix input (my nixpkgs.url is "github:nixos/nixpkgs/nixos-unstable"):

```
    cuda-packages.url = "github:ConnorBaker/cuda-packages";
    nixpkgs.follows = "cuda-packages/nixpkgs";
```

I then ran `sudo nix flake update` and  `sudo nixos-rebuild switch --upgrade` but even after downloading the flake cuda version is still 12.4:

```
nvcc --version
nvcc: NVIDIA (R) Cuda compiler driver
Copyright (c) 2005-2024 NVIDIA Corporation
Built on Tue_Feb_27_16:19:38_PST_2024
Cuda compilation tools, release 12.4, V12.4.99
Build cuda_12.4.r12.4/compiler.33961263_0
```
