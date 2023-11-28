From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Tue, 28 Nov 2023 20:26:02 +0000
Message-ID: <270611.c1830668862@nixpkgs.nixlore.dev>
In-Reply-To: <270611@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#issuecomment-1830668862
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please take a look at #233707. Part of the boot failure is due to depends not being honored.

Note that this PR here is about netboot.nix, not qemu-vm.nix.

`x-systemd.requires-mounts-for=` was in my first attempt as well but it seemed optional in the end.

Prepending the overlayfs parameters with `/sysroot` is identical.

In the other PR I am missing ensuring the existence of the upperdir and workdir. overlayfs won't create them by itself but it insists on them being there.
