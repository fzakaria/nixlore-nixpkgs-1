From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Thu, 21 Dec 2023 16:07:19 +0000
Message-ID: <275820.rc1434257270@nixpkgs.nixlore.dev>
In-Reply-To: <275820.patch.00caf7cc3104@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.patch.00caf7cc3104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1434257270
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga-gfx-ffi/0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch b/pkgs/by-name/ru/rutabaga-gfx-ffi/0002-rutabaga_gfx-super-ugly-workaround-to-get-private-ke.patch
> @@ -0,0 +1,75 @@
> [...]
> +                     prot,
> +                     MapFlags::MAP_SHARED,
> +                     Some(descriptor),
> +                     0,
> +-                )?
> ++                );
> ++                if let Err(Errno::EPERM) = res {
> ++                    if prot == ProtFlags::PROT_READ {

Why not just always check prot to get the right map flags, like [this](https://spectrum-os.org/git/spectrum/tree/pkgs/cloud-hypervisor/0002-virtio-devices-add-a-GPU-device.patch?id=a17f5d4abf9c4f49098cb65868f26c28d348ab0e#n239)?
