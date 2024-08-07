From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 07 Aug 2024 22:59:19 +0000
Message-ID: <324911.c2274487337@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2274487337
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it doesn't work, but it's not my fault! `systemd-boot` does not support passing arguments to arbitrary EFI binaries, only to the kernel EFI stub. I knew this when I was testing this PR back in July, but I kind of didn't want to believe and hoped I was doing something wrong.

Our options:
- Go back to the old "latest generation only" Xen with extraFiles.
  - I believe the cons are obvious here.
- Produce a UXKI: An Unified Xen Kernel Image, where `xen.efi` bundles `xen.cfg`, the kernel and the initrd.
  - The main con of this solution is that the full image takes up over 50MiB of disk space on the ESP, and we need one image per generation unless [this](https://github.com/systemd/systemd/pull/33512) is merged in upstream `systemd-boot`.
  - The main pro of this solution is that it trivialises SecureBoot when Lanzaboote is merged into NixOS, as we can just sign the UKI.
- The ideal solution would be to make an UKI that does not include the kernel/initrd, only the `xen.cfg`, and that bundled configuration file somehow tells Xen to access the kernel and initrd outside of the UKI. I have no idea if this is possible, but it would mean that the UKI only costs about 2MiB per generation, not 50+.

Thoughts?
