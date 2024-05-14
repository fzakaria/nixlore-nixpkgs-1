From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/qemu-vm: add opengl hardware acceleration option
Date: Tue, 14 May 2024 09:34:02 +0000
Message-ID: <279009.c2109731330@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009#issuecomment-2109731330
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this idea, and it'd be great to have more performant graphics on NixOS VMs.

> it looks like we could eventually support this if we enable & use [rutabaga](https://www.qemu.org/docs/master/system/devices/virtio-gpu.html#virtio-gpu-rutabaga) when building qemu.

If/when this happens, what option would we use?

Perhaps instead of `virtualisation.opengl`, it's worth introducing a `virtualisation.display` (or `virtualisation.gpu`) enum now, with value `virtio-gpu-gl-pci`. If/when we introduce rutabaga, we can add another value `virtio-gpu-rutabaga`.
