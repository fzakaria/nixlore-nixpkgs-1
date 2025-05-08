From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Thu, 08 May 2025 15:43:13 +0000
Message-ID: <404973.rc2079986173@nixpkgs.nixlore.dev>
In-Reply-To: <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2079986173
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix

```
❯ nix eval -f . --argstr system 'aarch64-linux' --arg 'config' '{ allowUnfree = true; cudaSupport = true; }' cudaPackages_11_0.cudnn-frontend.outPath
...
       error: attribute 'cuda_cccl' missing
       at /home/someone/Sources/nixpkgses/cuda/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix:21:5:
           20|   inherit (cudaPackages)
           21|     cuda_cccl
```
