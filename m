From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF.fd: Hardcoded directory on virt-manager (can break if profile don't referrence ovmf in the configuration after nix-collect-garbage)
Date: Sat, 05 Jul 2025 21:11:49 +0000
Message-ID: <378894.c3040247131@nixpkgs.nixlore.dev>
In-Reply-To: <378894@nixpkgs.nixlore.dev>
References: <378894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378894#issuecomment-3040247131
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #421549 addresses this issue.

This issue  was first fixed in 2017 but broke in 2019 after a libvirt change. To the best of my understanding, it's been broken since then.
The PR above makes the firmware (and NVRAM template) images available under a stable filesystem path (`/run/libvirt/nix-ovmf`), puts patched descriptors of these imaged under `/var/lib/qemu/firmware`, and simplifies the `virtualisation.libvirtd` module by removing `[...].qemu.ovmf` submodule.
