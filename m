From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 20 Aug 2024 22:20:03 +0000
Message-ID: <324911.c2299858975@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2299858975
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the systemd-boot stuff should be automatically disabled if `cfg.efi.enable` is set to `false`. I didn't touch the BIOS stuff at all; it seems really complicated to my simple brain, as it appears someone did to GRUB what I tried doing to systemd-boot and patched the main boot script itself.

Theoretically all you need to do is enable GRUB and Xen and it'd magically work. Your issue seems to be related to the xenfs module itself. If you can reach a root shell, could you try loading the xenfs module, mounting /proc/xen and restarting the systemd services?
