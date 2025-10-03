From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Fri, 03 Oct 2025 17:38:36 +0000
Message-ID: <421549.rc2402776556@nixpkgs.nixlore.dev>
In-Reply-To: <421549.rc2400973667@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev> <421549.rc2400973667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#discussion_r2402776556
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -116,11 +78,28 @@ let
>        };
>  
>        ovmf = mkOption {
> -        type = ovmfModule;

This is in `qemu` submodule and `mkRemovedOptionModule` only seems to work for removing submodules, but not submodules from submodules. We're still retaining its parent.

In fact on line 52 off the diff, you can see the prior version's identical of implementation for removing a defunct one.
