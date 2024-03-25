From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Mon, 25 Mar 2024 17:13:05 +0000
Message-ID: <284874.c2018501970@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-2018501970
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libvirtd.nix` adds nvram options for the default `.fd` files (I suppose this makes them selectable in virt-manager), and with its `libvirtd-config` service symlinks them into a fixed path under `/var/lib/libvirt` so that they could be referenced by that path from `xml`s and remain valid between system upgrades.

Nothing is offered for these `.ms.` secure-boot files, even if you set your QEMU's OVMF to use `OVMFFull.fd` as the package.

Should we add some way, controlled from editing the `virtualisation.libvirtd.qemu` configuration, to ship the secure boot versions in a way usable from virt-manager nicely?
