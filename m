From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Wed, 22 Nov 2023 23:47:51 +0000
Message-ID: <267335.c1823648875@nixpkgs.nixlore.dev>
In-Reply-To: <267335@nixpkgs.nixlore.dev>
References: <267335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267335#issuecomment-1823648875
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the exact reason but I guess that `nvidia-uvm` kernel module requires both `nvidia` kernel module and the some device files. Currently device files are created by `udev` here: https://github.com/NixOS/nixpkgs/blob/3bfde9f7106b94cd81ba8c59bf225fb96521c87e/nixos/modules/hardware/video/nvidia.nix#L272C76-L272C76

If we add `nvidia-uvm` to `boot.kernelModules`, `systemd-modules-load.service` will try to load `nvidia-uvm`. Because `nvidia-uvm.ko` depends on `nvidia.ko`, `nvidia.ko` will be loaded before loading `nvidia-uvm.ko`, while device files might not have been created when loading `nvidia-uvm.ko`.

I guess `softdep` / `post:` is executed after `udev` created `/dev/nvidiactl`, therefore `softdep` / `post:` can fix the error.
