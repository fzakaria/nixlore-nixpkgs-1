From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix multiplex builder isSupported check
Date: Thu, 18 Jan 2024 15:47:30 +0000
Message-ID: <281806.rc1457641958@nixpkgs.nixlore.dev>
In-Reply-To: <281806.patch.c9dca80340c9@nixpkgs.nixlore.dev>
References: <281806@nixpkgs.nixlore.dev> <281806.patch.c9dca80340c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281806#discussion_r1457641958
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix

```
❯ nix eval -I nixpkgs=flake:github:ConnorBaker/nixpkgs/fix/cudaPackages-multiplex-builder-isSupported-check -f '<nixpkgs>' --arg config '{ allowUnfree = true; cudaSupport = true; }' \
  cudaPackagesGoogle.cudnn_8_6.brokenConditions
{ "CUDA version is too new" = true; "CUDA version is too old" = false; }
```
...expected: all `false`, `tensorflow.outPath` evaluat-able without `allowBroken`

Cf. https://github.com/NixOS/nixpkgs/issues/281568
