From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kernel 6.6
Date: Tue, 31 Oct 2023 21:06:49 +0000
Message-ID: <264313.c1788036275@nixpkgs.nixlore.dev>
In-Reply-To: <264313@nixpkgs.nixlore.dev>
References: <264313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264313#issuecomment-1788036275
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing some issues with kernel 6.6 and framebuffer console. On an amdgpu machine, it goes black during boot, and I need to log in and startx blindly (I don't use a graphical login manager). On a virtio-vga/virgl qemu VM, it freezes when loading modules, and I need to also continue blindly.
Most relevant difference I could find between boot dmesg on 6.5.x  and 6.6 in both machines is `kernel: fbcon: amdgpudrmfb (fb0) is primary device` / `kernel: fbcon: virtio_gpudrmfb (fb0) is primary device` lines, present in 6.5 and absent in 6.6.
I'm investigating, but [Arch seems to have changed some CONFIG_FB Kconfigs](https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-/commit/af4715d5ae0910a63a02c57c80f25737c8811fde#dfba7aade0868074c2861c98e2a9a92f3178a51b_6888_6919) which may be related.
