From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: allow passing diskSize...
Date: Sun, 05 Jan 2025 15:58:56 +0000
Message-ID: <349624.rc1903298182@nixpkgs.nixlore.dev>
In-Reply-To: <349624.patch.ee036b1f752d@nixpkgs.nixlore.dev>
References: <349624@nixpkgs.nixlore.dev> <349624.patch.ee036b1f752d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349624#discussion_r1903298182
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -111,14 +111,12 @@ let
> [...]
> -            # FIXME: raise this issue to upstream.
>              ${qemu}/bin/qemu-img create \
>                -f qcow2 \
>                -b ${systemImage}/nixos.qcow2 \
>                -F qcow2 \
> -              "$NIX_DISK_IMAGE"
> +              "$NIX_DISK_IMAGE" \
> +              "${toString cfg.diskSize}M"

default diskSize is 1024, which can cause to small images.
I would keep the old behaviour if diskSize is auto
