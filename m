From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards unified image builders
Date: Mon, 30 Sep 2024 13:31:24 +0000
Message-ID: <324817.c2383204182@nixpkgs.nixlore.dev>
In-Reply-To: <324817@nixpkgs.nixlore.dev>
References: <324817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324817#issuecomment-2383204182
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make-disk-image.nix` seems to be in a little bit of rough shape. I'm running into flakiness due to its use of `cptofs` https://github.com/NixOS/nixpkgs/issues/345492

Given all uses of `make-disk-image.nix` inside of nixpkgs all use `ext4` I'm curious if we can unify it with other stuff.

Idealy I'd switch to `repart` but I'd need some features added on top of repart:

Support grub in hybrid  mode (needed for cloud images) as they don't support UEFI boot often.
In general; unified support for "installing" a bootloader.

I wonder if the quickest way for this would be to write a tiny `runInLinuxVM` wrapper that calls `NIXOS_INSTALL_BOOTLOADER=1 switch-to-configuration boot`.


It's not ideal (we can probably install bootloaders without needing a VM) but we know it works.
