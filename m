From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildInLinuxVM: switch from 9p to virtiofs
Date: Thu, 12 Dec 2024 14:12:24 +0000
Message-ID: <362081.rc1882208036@nixpkgs.nixlore.dev>
In-Reply-To: <362081.rc1871555300@nixpkgs.nixlore.dev>
References: <362081@nixpkgs.nixlore.dev> <362081.rc1871555300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362081#discussion_r1882208036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -222,8 +222,10 @@ rec {
>      ${if (customQemu != null) then customQemu else (qemu-common.qemuBinary qemu)} \
>        -nographic -no-reboot \
>        -device virtio-rng-pci \
> -      -virtfs local,path=${storeDir},security_model=none,mount_tag=store \
> -      -virtfs local,path=xchg,security_model=none,mount_tag=xchg \
> +      -chardev socket,id=store,path=./virtio-store.sock \

Dropped.
