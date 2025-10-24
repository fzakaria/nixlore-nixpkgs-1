From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Fri, 24 Oct 2025 18:09:25 +0000
Message-ID: <421549.c3444316845@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3444316845
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Purely from an unfamiliar user perspective, though, are these overrides for hardware TPM I had necessary now that there is no OVMF submodule? I am asking in case anyone stumbles on this thread and has the same overrides enabled.

Following the [release notes related to this change](https://github.com/nixos/nixpkgs/blob/e744158bf0d670de06595384e66858c4e79f2475/nixos/doc/manual/release-notes/rl-2511.section.md?plain=1#L151-L162), if you change your `loader` to `/run/libvirt/nix-ovmf/edk2-x86_64-secure-code.fd`, you will get the edk2 image with secure boot feature. `tpmSupport` is [already the default](https://gitlab.com/qemu-project/qemu/-/blob/master/roms/edk2-build.config#L13-15) for OVMF images distributed by QEMU.

How to edit the VM configs using `virsh` is also in the release notes.https://github.com/nixos/nixpkgs/blob/e744158bf0d670de06595384e66858c4e79f2475/nixos/doc/manual/release-notes/rl-2511.section.md?plain=1#L147
